import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:http/http.dart' as http;
import 'package:just_audio/just_audio.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../config/env.dart';

/// Speaks Celia's Avatar Mode and coach chat replies using Google Gemini 3.8
/// Flash-Lite TTS ("Sulafat" voice) via `/api/mobile/tts`, with automatic
/// fallback to on-device [FlutterTts] if offline or unauthenticated.
class ChatTtsService {
  ChatTtsService({
    FlutterTts? tts,
    AudioPlayer? player,
    http.Client? client,
    FirebaseAuth? auth,
    String? baseUrl,
  }) : _tts = tts ?? FlutterTts(),
       _player = player ?? AudioPlayer(),
       _client = client ?? http.Client(),
       _injectedAuth = auth,
       _baseUrl = baseUrl ?? Env.celiaBackendBaseUrl;

  static const _cacheNamespace = 'gemini_3_8_lite_sulafat_v1';
  static const _tokenReuseTtl = Duration(minutes: 50);

  final FlutterTts _tts;
  final AudioPlayer _player;
  final http.Client _client;
  final FirebaseAuth? _injectedAuth;
  final String _baseUrl;

  FirebaseAuth get _auth => _injectedAuth ?? FirebaseAuth.instance;

  Directory? _cacheDir;
  bool _fallbackEngineReady = false;
  int _generation = 0;
  final List<Timer> _wordTimers = [];
  String? _cachedIdToken;
  DateTime? _cachedIdTokenAt;

  /// Called with each word as Celia speaks it so the VRoid avatar moves its
  /// mouth in step with the voice.
  void Function(String word)? onWord;

  /// Called when audible playback actually begins (after network fetch).
  void Function()? onSpeechStart;

  /// Called when an utterance finishes or is cancelled.
  void Function()? onSpeechEnd;

  Future<void> warmUp({String localeName = 'en'}) async {
    // Pre-create local cache directory; keep fallback engine lazy unless needed.
    try {
      await _ensureCacheDir();
    } catch (_) {}
    unawaited(prefetchAuthToken());
  }

  /// Prefetch Firebase ID token so the next speak() skips auth round-trip.
  Future<void> prefetchAuthToken({bool forceRefresh = false}) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return;
      final token = await user.getIdToken(forceRefresh);
      if (token == null || token.isEmpty) return;
      _cachedIdToken = token;
      _cachedIdTokenAt = DateTime.now();
    } catch (e) {
      debugPrint('ChatTtsService: token prefetch failed: $e');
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

  Future<void> speak(String text, {String localeName = 'en'}) async {
    final cleaned = _forSpeech(text);
    if (cleaned.isEmpty) return;

    final generation = ++_generation;
    await _stopActivePlayback();
    if (generation != _generation) return;

    try {
      var spokeCloud = await _speakWithGeminiSulafat(
        cleaned,
        localeName: localeName,
        generation: generation,
      );
      if (generation != _generation) return;
      // One forced-token retry before falling back to robotic on-device TTS.
      if (!spokeCloud) {
        await prefetchAuthToken(forceRefresh: true);
        if (generation != _generation) return;
        spokeCloud = await _speakWithGeminiSulafat(
          cleaned,
          localeName: localeName,
          generation: generation,
        );
      }
      if (generation != _generation) return;
      if (spokeCloud) {
        onSpeechEnd?.call();
        return;
      }

      // Offline / missing server key fallback so Celia is never silent.
      await _speakWithDeviceFallback(
        cleaned,
        localeName: localeName,
        generation: generation,
      );
      if (generation == _generation) {
        onSpeechEnd?.call();
      }
    } catch (e) {
      debugPrint('ChatTtsService: speak failed: $e');
      if (generation == _generation) {
        onSpeechEnd?.call();
      }
    } finally {
      if (generation == _generation) {
        _cancelWordTimers();
      }
    }
  }

  Future<void> stop() async {
    _generation++;
    await _stopActivePlayback();
    onSpeechEnd?.call();
  }

  Future<void> dispose() async {
    _generation++;
    await _stopActivePlayback();
    try {
      await _player.dispose();
    } catch (_) {}
    _client.close();
  }

  Future<void> _stopActivePlayback() async {
    _cancelWordTimers();
    try {
      if (_player.playing) {
        await _player.stop();
      }
    } catch (_) {}
    if (_fallbackEngineReady) {
      try {
        await _tts.stop();
      } catch (_) {}
    }
  }

  void _cancelWordTimers() {
    for (final timer in _wordTimers) {
      timer.cancel();
    }
    _wordTimers.clear();
  }

  Future<Directory> _ensureCacheDir() async {
    final existing = _cacheDir;
    if (existing != null) return existing;
    final root = await getTemporaryDirectory();
    final dir = Directory(p.join(root.path, 'celia_tts_sulafat'));
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return _cacheDir = dir;
  }

  String _cacheKey(String text, String locale) {
    final digest = sha256.convert(
      utf8.encode('$_cacheNamespace\u0000$locale\u0000$text'),
    );
    return digest.toString();
  }

  Future<File?> _fetchOrReadCachedClip(
    String cleanedText, {
    required String localeName,
    required int generation,
  }) async {
    final dir = await _ensureCacheDir();
    final key = _cacheKey(cleanedText, localeName);
    final wavFile = File(p.join(dir.path, '$key.wav'));
    if (await wavFile.exists() && await wavFile.length() > 44) {
      return wavFile;
    }

    if (generation != _generation) return null;

    Future<http.Response> postWithToken(String token) {
      return _client
          .post(
            Uri.parse('$_baseUrl/api/mobile/tts'),
            headers: {
              'Authorization': 'Bearer $token',
              'Content-Type': 'application/json',
            },
            body: jsonEncode({
              'text': cleanedText,
              'locale': localeName,
            }),
          )
          .timeout(const Duration(seconds: 25));
    }

    var idToken = await _idToken();
    if (idToken == null || idToken.isEmpty) return null;
    if (generation != _generation) return null;

    var response = await postWithToken(idToken);
    if (response.statusCode == 401 || response.statusCode == 403) {
      _cachedIdToken = null;
      _cachedIdTokenAt = null;
      await prefetchAuthToken(forceRefresh: true);
      idToken = _cachedIdToken;
      if (idToken == null || idToken.isEmpty || generation != _generation) {
        return null;
      }
      response = await postWithToken(idToken);
    }

    if (response.statusCode != 200 || response.bodyBytes.isEmpty) {
      debugPrint(
        'ChatTtsService: Gemini TTS returned ${response.statusCode}: '
        '${response.body.length > 200 ? response.body.substring(0, 200) : response.body}',
      );
      return null;
    }

    await wavFile.writeAsBytes(response.bodyBytes, flush: true);
    return wavFile;
  }

  Future<bool> _speakWithGeminiSulafat(
    String cleanedText, {
    required String localeName,
    required int generation,
  }) async {
    File? audioFile;
    try {
      audioFile = await _fetchOrReadCachedClip(
        cleanedText,
        localeName: localeName,
        generation: generation,
      );
    } catch (e) {
      debugPrint('ChatTtsService: cloud fetch failed, falling back: $e');
      return false;
    }

    if (audioFile == null || generation != _generation) {
      return audioFile != null;
    }

    try {
      final loadedDuration = await _player.setFilePath(audioFile.path);
      if (generation != _generation) return true;

      final duration =
          loadedDuration ?? await _estimateWavDuration(audioFile) ??
          Duration(milliseconds: (cleanedText.length * 62).clamp(600, 30000));

      final completed = Completer<void>();
      var speechStarted = false;
      late final StreamSubscription<PlayerState> sub;
      sub = _player.playerStateStream.listen(
        (state) {
          if (!speechStarted &&
              state.playing &&
              state.processingState == ProcessingState.ready) {
            speechStarted = true;
            if (generation == _generation) {
              onSpeechStart?.call();
              _scheduleWordLipSync(
                cleanedText,
                totalDuration: duration,
                generation: generation,
              );
            }
          }
          if (state.processingState == ProcessingState.completed &&
              !completed.isCompleted) {
            completed.complete();
          }
        },
        onError: (_) {
          if (!completed.isCompleted) completed.complete();
        },
      );

      try {
        await _player.play();
        // Some platforms emit playing after play() returns; ensure start fires.
        if (!speechStarted && generation == _generation) {
          speechStarted = true;
          onSpeechStart?.call();
          _scheduleWordLipSync(
            cleanedText,
            totalDuration: duration,
            generation: generation,
          );
        }
        if (!completed.isCompleted && generation == _generation) {
          await completed.future.timeout(
            duration + const Duration(seconds: 3),
            onTimeout: () {},
          );
        }
      } finally {
        await sub.cancel();
        _cancelWordTimers();
      }

      return true;
    } catch (e) {
      debugPrint('ChatTtsService: audio playback failed, falling back: $e');
      _cancelWordTimers();
      return false;
    }
  }

  /// Schedules `onWord` callbacks across the real audio duration so Celia's 3D
  /// mouth visemes stay synchronized with Sulafat's voice.
  void _scheduleWordLipSync(
    String text, {
    required Duration totalDuration,
    required int generation,
  }) {
    _cancelWordTimers();
    if (onWord == null) return;

    final words = text
        .split(RegExp(r'\s+'))
        .map((w) => w.trim())
        .where((w) => w.isNotEmpty)
        .toList();
    if (words.isEmpty) return;

    double wordWeight(String word) {
      final base = word.replaceAll(RegExp(r'[^\p{L}\p{N}]', unicode: true), '');
      var weight = (base.isEmpty ? 1 : base.length).toDouble();
      if (RegExp(r'[.!?…]$').hasMatch(word)) {
        weight += 3.2;
      } else if (RegExp(r'[,;:—–-]$').hasMatch(word)) {
        weight += 1.6;
      }
      return weight;
    }

    final weights = words.map(wordWeight).toList();
    final totalWeight = weights.fold<double>(0, (sum, w) => sum + w);
    if (totalWeight <= 0) return;

    // Leave a tiny lead-in/tail margin for natural breath framing in WAV clips.
    final usableMs = (totalDuration.inMilliseconds * 0.94).round().clamp(
      250,
      120000,
    );

    var cumulativeWeight = 0.0;
    for (var i = 0; i < words.length; i++) {
      final word = words[i];
      final startMs = ((cumulativeWeight / totalWeight) * usableMs).round();
      cumulativeWeight += weights[i];

      final timer = Timer(Duration(milliseconds: startMs), () {
        if (generation != _generation) return;
        onWord?.call(word);
      });
      _wordTimers.add(timer);
    }
  }

  static Future<Duration?> _estimateWavDuration(File wavFile) async {
    try {
      final length = await wavFile.length();
      if (length <= 44) return null;
      final headerBytes = await wavFile.openRead(0, 44).fold<List<int>>(
        <int>[],
        (acc, chunk) => acc..addAll(chunk),
      );
      if (headerBytes.length < 32) return null;
      final bd = ByteData.sublistView(Uint8List.fromList(headerBytes));
      // Standard RIFF WAV byteRate sits at offset 28 (little-endian uint32).
      final byteRate = bd.getUint32(28, Endian.little);
      if (byteRate <= 0) return null;
      final ms = (((length - 44) / byteRate) * 1000).round();
      if (ms <= 0) return null;
      return Duration(milliseconds: ms);
    } catch (_) {
      return null;
    }
  }

  Future<void> _speakWithDeviceFallback(
    String cleaned, {
    required String localeName,
    required int generation,
  }) async {
    await _ensureFallbackEngine(localeName);
    if (!_fallbackEngineReady || generation != _generation) return;
    await _tts.stop();
    if (generation != _generation) return;
    if (generation == _generation) {
      onSpeechStart?.call();
    }
    await _tts.speak(cleaned);
  }

  Future<void> _ensureFallbackEngine(String localeName) async {
    if (_fallbackEngineReady) return;
    try {
      await _tts.awaitSpeakCompletion(true);
      await _tts.setVolume(1.0);
      _tts.setProgressHandler((text, start, end, word) {
        onWord?.call(word);
      });
      await _tts.setSpeechRate(Platform.isIOS ? 0.48 : 0.5);
      await _tts.setPitch(1.0);

      final locale = _ttsLocale(localeName);
      final langResult = await _tts.setLanguage(locale);
      if (langResult == 0 || langResult == false) {
        await _tts.setLanguage('en-US');
      }

      if (Platform.isIOS) {
        await _tts.setIosAudioCategory(
          IosTextToSpeechAudioCategory.playback,
          [
            IosTextToSpeechAudioCategoryOptions.allowBluetooth,
            IosTextToSpeechAudioCategoryOptions.allowBluetoothA2DP,
            IosTextToSpeechAudioCategoryOptions.mixWithOthers,
            IosTextToSpeechAudioCategoryOptions.defaultToSpeaker,
          ],
          IosTextToSpeechAudioMode.voicePrompt,
        );
      } else if (Platform.isAndroid) {
        await _tts.setAudioAttributesForNavigation();
      }

      _fallbackEngineReady = true;
    } catch (e) {
      debugPrint('ChatTtsService: fallback TTS init failed: $e');
    }
  }

  /// Strip markdown noise so TTS does not read asterisks and headings aloud.
  static String _forSpeech(String raw) {
    var text = raw.trim();
    if (text.isEmpty) return '';
    text = text.replaceAll(RegExp(r'```[\s\S]*?```'), ' ');
    text = text.replaceAllMapped(RegExp(r'`([^`]*)`'), (m) => m[1] ?? '');
    text = text.replaceAllMapped(
      RegExp(r'\*\*([^*]+)\*\*'),
      (m) => m[1] ?? '',
    );
    text = text.replaceAllMapped(RegExp(r'\*([^*]+)\*'), (m) => m[1] ?? '');
    text = text.replaceAll(RegExp(r'^#{1,6}\s*', multiLine: true), '');
    text = text.replaceAllMapped(
      RegExp(r'\[([^\]]+)\]\([^)]+\)'),
      (m) => m[1] ?? '',
    );
    text = text.replaceAll(RegExp(r'\s+'), ' ').trim();
    return text;
  }

  static String _ttsLocale(String localeName) {
    final raw = localeName.trim().replaceAll('_', '-');
    if (raw.isEmpty) return 'en-US';
    final parts = raw.split('-');
    final lang = parts.first.toLowerCase();
    if (parts.length >= 2) {
      return '$lang-${parts[1].toUpperCase()}';
    }
    return switch (lang) {
      'en' => 'en-US',
      'es' => 'es-ES',
      'zh' => 'zh-CN',
      'hi' => 'hi-IN',
      'ar' => 'ar-SA',
      'fr' => 'fr-FR',
      'pt' => 'pt-BR',
      'ru' => 'ru-RU',
      'ja' => 'ja-JP',
      'de' => 'de-DE',
      'ko' => 'ko-KR',
      'it' => 'it-IT',
      'tr' => 'tr-TR',
      'id' => 'id-ID',
      'vi' => 'vi-VN',
      'th' => 'th-TH',
      'pl' => 'pl-PL',
      'nl' => 'nl-NL',
      _ => 'en-US',
    };
  }
}
