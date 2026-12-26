import 'dart:async';
import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:http/http.dart' as http;

import '../config/env.dart';
import '../models/celia_memory.dart';

/// Talks to `/api/mobile/memory`.
///
/// Memory is private to the signed-in Firebase account and shared by text chat
/// and Avatar Mode. The app never writes facts itself; it only lists and deletes
/// what the backend extracted.
class MemoryService {
  MemoryService({FirebaseAuth? firebaseAuth, http.Client? httpClient})
    : _injectedAuth = firebaseAuth,
      _httpClient = httpClient ?? http.Client();

  final FirebaseAuth? _injectedAuth;
  final http.Client _httpClient;

  FirebaseAuth get _firebaseAuth => _injectedAuth ?? FirebaseAuth.instance;

  static const Duration _timeout = Duration(seconds: 20);

  @visibleForTesting
  static String Function() backendBaseUrl = () => Env.celiaBackendBaseUrl;

  Future<CeliaMemorySnapshot> fetch() async {
    final json = await _send('GET', '/api/mobile/memory');
    return CeliaMemorySnapshot.fromJson(json);
  }

  Future<void> deleteItem({required String type, required String id}) async {
    final query = Uri(queryParameters: {'type': type, 'id': id}).query;
    await _send('DELETE', '/api/mobile/memory?$query');
  }

  Future<void> clearAll() async {
    await _send('DELETE', '/api/mobile/memory');
  }

  Future<Map<String, dynamic>> _send(String method, String path) async {
    final base = backendBaseUrl().trim();
    if (base.isEmpty) {
      throw const MemoryException('CELIA_BACKEND_BASE_URL is not set');
    }

    final user = _firebaseAuth.currentUser;
    if (user == null) throw const MemoryException('Not signed in');
    final token = await user.getIdToken();
    if (token == null || token.isEmpty) {
      throw const MemoryException('Not signed in');
    }

    final uri = Uri.parse('$base$path');
    final headers = {'Authorization': 'Bearer $token'};

    final http.Response response;
    try {
      final request = method == 'GET'
          ? _httpClient.get(uri, headers: headers)
          : _httpClient.delete(uri, headers: headers);
      response = await request.timeout(_timeout);
    } on TimeoutException {
      throw const MemoryException('Request timed out');
    } catch (e) {
      throw MemoryException('Network error: $e');
    }

    final text = utf8.decode(response.bodyBytes);
    final decoded = text.isNotEmpty ? jsonDecode(text) : <String, dynamic>{};
    final json = decoded is Map
        ? Map<String, dynamic>.from(decoded)
        : <String, dynamic>{};

    if (response.statusCode >= 200 && response.statusCode < 300) return json;
    if (response.statusCode == 401) {
      throw const MemoryException('Not signed in');
    }
    throw MemoryException(
      json['error']?.toString() ?? 'Request failed (${response.statusCode})',
    );
  }
}

class MemoryException implements Exception {
  const MemoryException(this.message);

  final String message;

  @override
  String toString() => message;
}
