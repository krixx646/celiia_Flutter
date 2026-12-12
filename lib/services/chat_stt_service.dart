import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

import '../config/env.dart';

/// Push-to-talk speech recognition backed by Google Gemini 3.5 Transcribe
/// (`/api/mobile/stt`).
///
/// Captures clean 16 kHz mono audio locally while the mic is held and uploads
/// the finished clip on release so recognition does not depend on inconsistent
/// OS-level speech recognizers across Android OEMs.
class ChatSttService {
  ChatSttService({
    AudioRecorder? recorder,
    http.Client? client,
    FirebaseAuth? auth,
    String? baseUrl,
  }) : _recorder = recorder ?? AudioRecorder(),
       _client = client ?? http.Client(),
       _injectedAuth = auth,
       _baseUrl = baseUrl ?? Env.celiaBackendBaseUrl;

  final AudioRecorder _recorder;
  final http.Client _client;
  final FirebaseAuth? _injectedAuth;
  final String _baseUrl;

  FirebaseAuth get _auth => _injectedAuth ?? FirebaseAuth.instance;

  static const _tokenReuseTtl = Duration(minutes: 50);

  bool _available = false;
  bool _recording = false;
  DateTime? _startedAt;
  String? _activePath;
  String _activeMimeType = 'audio/m4a';
  void Function(String text)? _onPartial;
  String? _cachedIdToken;
  DateTime? _cachedIdTokenAt;

  /// Set when [stop] ends without a transcript because of a transport/auth
  /// failure (as opposed to silence / a too-short tap).
  String? lastFailure;

  bool get isListening => _recording;
  bool get isAvailable => _available;

  Future<bool> ensureReady() async {
    try {
      _available = await _recorder.hasPermission();
    } catch (e) {
      debugPrint('ChatSttService: permission check failed: $e');
      _available = false;
    }
    return _available;
  }

  /// Prefetch Firebase ID token while the mic is held so stop() uploads faster.
  Future<void> prefetchAuthToken({bool forceRefresh = false}) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return;
      final token = await user.getIdToken(forceRefresh);
      if (token == null || token.isEmpty) return;
      _cachedIdToken = token;
      _cachedIdTokenAt = DateTime.now();
    } catch (e) {
      debugPrint('ChatSttService: token prefetch failed: $e');
    }
  }

  Future<String?> _idToken() async {
    final cached = _cachedIdToken;
    final cachedAt = _cachedIdTokenAt;
    if (cached != null &&
        cached.isNotEmpty &&
        cachedAt != null &&
        DateTime.now().difference(cachedAt) < _tokenReuseTtl) {
      return cached;
    }
    await prefetchAuthToken();
    return _cachedIdToken;
  }

  /// Starts recording microphone audio. When `stop()` completes transcription,
  /// the final transcript is also emitted through [onPartial].
  Future<bool> start({
    required void Function(String text) onPartial,
    String localeId = 'en_US',
  }) async {
    final ready = await ensureReady();
    if (!ready) return false;

    if (_recording) {
      await cancel();
    }

    try {
      final useAac = await _recorder.isEncoderSupported(AudioEncoder.aacLc);
      final encoder = useAac ? AudioEncoder.aacLc : AudioEncoder.wav;
      final ext = useAac ? 'm4a' : 'wav';
      _activeMimeType = useAac ? 'audio/m4a' : 'audio/wav';

      final tempDir = await getTemporaryDirectory();
      final filePath = p.join(
        tempDir.path,
        'celia_stt_${DateTime.now().microsecondsSinceEpoch}.$ext',
      );

      await _recorder.start(
        RecordConfig(
          encoder: encoder,
          sampleRate: 16000,
          numChannels: 1,
          bitRate: 64000,
          autoGain: true,
          echoCancel: true,
          noiseSuppress: true,
        ),
        path: filePath,
      );

      _activePath = filePath;
      _startedAt = DateTime.now();
      _onPartial = onPartial;
      _recording = true;
      return true;
    } catch (e) {
      debugPrint('ChatSttService: record start failed: $e');
      _recording = false;
      _activePath = null;
      return false;
    }
  }

  /// Stops recording, uploads the audio clip to `/api/mobile/stt` (Gemini 3.5
  /// Transcribe), and returns the recognized transcript.
  Future<String> stop() async {
    if (!_recording) return '';
    _recording = false;
    lastFailure = null;

    final startedAt = _startedAt;
    final fallbackPath = _activePath;
    final mimeType = _activeMimeType;
    final partialCallback = _onPartial;
    _startedAt = null;
    _activePath = null;
    _onPartial = null;

    String? recordedPath;
    try {
      recordedPath = await _recorder.stop();
    } catch (e) {
      debugPrint('ChatSttService: recorder stop failed: $e');
      lastFailure = 'recorder-stop';
    }

    final filePath = recordedPath ?? fallbackPath;
    if (filePath == null || filePath.isEmpty) {
      lastFailure ??= 'no-audio';
      return '';
    }

    final file = File(filePath);
    try {
      // Ignore accidental sub-220ms taps so we do not transcribe empty clicks.
      if (startedAt != null &&
          DateTime.now().difference(startedAt) <
              const Duration(milliseconds: 220)) {
        return '';
      }

      if (!await file.exists()) {
        lastFailure = 'no-audio';
        return '';
      }
      final bytes = await file.readAsBytes();
      if (bytes.length < 256) return '';

      final transcript = await _transcribeAudioBytes(
        bytes,
        fileName: p.basename(filePath),
        mimeType: mimeType,
      );
      if (transcript.isNotEmpty) {
        partialCallback?.call(transcript);
      }
      return transcript;
    } catch (e) {
      debugPrint('ChatSttService: transcription failed: $e');
      lastFailure = 'transcribe';
      return '';
    } finally {
      unawaited(_safeDelete(file));
    }
  }

  Future<String> _transcribeAudioBytes(
    Uint8List bytes, {
    required String fileName,
    required String mimeType,
  }) async {
    if (_auth.currentUser == null) {
      debugPrint('ChatSttService: no authenticated Firebase user');
      lastFailure = 'auth';
      return '';
    }
    final idToken = await _idToken();
    if (idToken == null || idToken.isEmpty) {
      lastFailure = 'auth';
      return '';
    }

    final uri = Uri.parse('$_baseUrl/api/mobile/stt');
    final response = await _client
        .post(
          uri,
          headers: {
            'Authorization': 'Bearer $idToken',
            'Content-Type': 'application/json',
          },
          body: jsonEncode({
            'audioBase64': base64Encode(bytes),
            'mimeType': mimeType,
            'fileName': fileName,
          }),
        )
        .timeout(const Duration(seconds: 25));

    if (response.statusCode != 200) {
      debugPrint(
        'ChatSttService: backend STT returned ${response.statusCode}: '
        '${response.body}',
      );
      lastFailure = 'backend-${response.statusCode}';
      return '';
    }

    final decoded = jsonDecode(response.body);
    if (decoded is Map<String, dynamic>) {
      final text = decoded['text'];
      if (text is String) return text.trim();
    }
    return '';
  }

  Future<void> cancel() async {
    _recording = false;
    final path = _activePath;
    _activePath = null;
    _startedAt = null;
    _onPartial = null;
    try {
      await _recorder.cancel();
    } catch (_) {}
    if (path != null && path.isNotEmpty) {
      unawaited(_safeDelete(File(path)));
    }
  }

  void dispose() {
    _recording = false;
    _onPartial = null;
    unawaited(_recorder.dispose());
    _client.close();
  }

  static Future<void> _safeDelete(File file) async {
    try {
      if (await file.exists()) {
        await file.delete();
      }
    } catch (_) {}
  }
}
