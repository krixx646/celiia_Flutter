import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../config/env.dart';

/// Gemini Sulafat TTS via `/api/mobile/tts` for guided-workout coaching cues.
///
/// Clips are cached on disk so repeated counts ("three", "Rest") stay snappy
/// after the first fetch. Callers should [prefetch] common lines during warm-up.
class WorkoutTtsService {
  WorkoutTtsService({
    http.Client? client,
    FirebaseAuth? auth,
    String? baseUrl,
  }) : _client = client ?? http.Client(),
       _injectedAuth = auth,
       _baseUrl = baseUrl ?? Env.celiaBackendBaseUrl;

  static const _tokenReuseTtl = Duration(minutes: 50);

  final http.Client _client;
  final FirebaseAuth? _injectedAuth;
  final String _baseUrl;

  /// Resolved on use so constructing the service does not require Firebase to
  /// be initialised.
  FirebaseAuth get _auth => _injectedAuth ?? FirebaseAuth.instance;

  Directory? _cacheDir;
  String? _cachedIdToken;
  DateTime? _cachedIdTokenAt;

  Future<Directory> _dir() async {
    final existing = _cacheDir;
    if (existing != null) return existing;
    final root = await getApplicationSupportDirectory();
    final dir = Directory(p.join(root.path, 'workout_tts_sulafat_v1'));
    if (!await dir.exists()) await dir.create(recursive: true);
    return _cacheDir = dir;
  }

  String _fileKey(String text, String locale) {
    final digest = sha256.convert(utf8.encode('$locale\u0000$text'));
    return digest.toString();
  }

  Future<void> prefetchAuthToken({bool forceRefresh = false}) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return;
      final token = await user.getIdToken(forceRefresh);
      if (token == null || token.isEmpty) return;
      _cachedIdToken = token;
      _cachedIdTokenAt = DateTime.now();
    } catch (e) {
      debugPrint('WorkoutTtsService: token prefetch failed: $e');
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

  /// Returns a local WAV path for [text] spoken in [locale], synthesizing
  /// through Gemini when the clip is not already cached.
  Future<String?> speakFile(String text, {required String locale}) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return null;

    final dir = await _dir();
    final key = _fileKey(trimmed, locale);
    final file = File(p.join(dir.path, '$key.wav'));
    if (await file.exists() && await file.length() > 44) return file.path;

    var idToken = await _idToken();
    if (idToken == null || idToken.isEmpty) return null;

    Future<http.Response> post(String token) {
      return _client
          .post(
            Uri.parse('$_baseUrl/api/mobile/tts'),
            headers: {
              'Authorization': 'Bearer $token',
              'Content-Type': 'application/json',
            },
            body: jsonEncode({'text': trimmed, 'locale': locale}),
          )
          .timeout(const Duration(seconds: 20));
    }

    var response = await post(idToken);
    if (response.statusCode == 401 || response.statusCode == 403) {
      _cachedIdToken = null;
      _cachedIdTokenAt = null;
      await prefetchAuthToken(forceRefresh: true);
      idToken = _cachedIdToken;
      if (idToken == null || idToken.isEmpty) return null;
      response = await post(idToken);
    }

    if (response.statusCode != 200 || response.bodyBytes.isEmpty) {
      debugPrint(
        'WorkoutTtsService: speak failed ${response.statusCode} '
        '${response.body}',
      );
      return null;
    }

    await file.writeAsBytes(response.bodyBytes, flush: true);
    return file.path;
  }

  /// Warm the disk cache for the lines a session is about to need.
  Future<void> prefetch(Iterable<String> lines, {required String locale}) async {
    await prefetchAuthToken();
    for (final line in lines) {
      try {
        await speakFile(line, locale: locale);
      } catch (e) {
        debugPrint('WorkoutTtsService: prefetch skipped "$line": $e');
      }
    }
  }

  void dispose() {
    _client.close();
  }
}
