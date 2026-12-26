import 'dart:convert';

import 'package:celia_flutter/services/memory_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mocktail/mocktail.dart';

class MockFirebaseAuth extends Mock implements FirebaseAuth {}

class MockUser extends Mock implements User {}

void main() {
  late MockFirebaseAuth auth;

  setUp(() {
    auth = MockFirebaseAuth();
    final user = MockUser();
    when(() => auth.currentUser).thenReturn(user);
    when(() => user.getIdToken()).thenAnswer((_) async => 'token');
    MemoryService.backendBaseUrl = () => 'https://example.test';
  });

  MemoryService serviceReturning(
    Object body, {
    int status = 200,
    void Function(http.Request request)? onRequest,
  }) {
    final client = MockClient((request) async {
      onRequest?.call(request);
      return http.Response(
        body is String ? body : jsonEncode(body),
        status,
        headers: {'content-type': 'application/json'},
      );
    });
    return MemoryService(firebaseAuth: auth, httpClient: client);
  }

  test('fetch parses facts and avatar summaries', () async {
    final service = serviceReturning({
      'facts': [
        {
          'id': 'f1',
          'category': 'diet',
          'fact': 'Prefers evening workouts',
          'source': 'explicit',
        },
      ],
      'episodes': [
        {
          'id': 'e1',
          'mode': 'avatar',
          'summary': 'Asked for a 20-minute session.',
          'openLoops': ['Follow up on knee'],
        },
      ],
    });

    final memory = await service.fetch();
    expect(memory.facts.single.fact, 'Prefers evening workouts');
    expect(memory.facts.single.isExplicit, isTrue);
    expect(memory.episodes.single.fromAvatar, isTrue);
    expect(memory.episodes.single.openLoops, ['Follow up on knee']);
  });

  test('delete sends the bearer token and item id', () async {
    String? authorization;
    String? path;

    final service = serviceReturning(
      {'deleted': true},
      onRequest: (request) {
        authorization = request.headers['Authorization'];
        path = request.url.toString();
      },
    );

    await service.deleteItem(type: 'fact', id: 'abc');
    expect(authorization, 'Bearer token');
    expect(path, contains('type=fact'));
    expect(path, contains('id=abc'));
  });

  test('an expired session surfaces as not signed in', () async {
    final service = serviceReturning({'error': 'Unauthorized'}, status: 401);
    expect(() => service.fetch(), throwsA(isA<MemoryException>()));
  });
}
