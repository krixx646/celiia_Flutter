import 'package:celia_flutter/l10n/app_localizations.dart';
import 'package:celia_flutter/models/celia_memory.dart';
import 'package:celia_flutter/providers/theme_provider.dart';
import 'package:celia_flutter/screens/profile/memory_screen.dart';
import 'package:celia_flutter/services/memory_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

class _FakeMemoryService extends MemoryService {
  _FakeMemoryService(this.snapshot);

  CeliaMemorySnapshot snapshot;
  final deleted = <String>[];
  var cleared = false;

  @override
  Future<CeliaMemorySnapshot> fetch() async => snapshot;

  @override
  Future<void> deleteItem({required String type, required String id}) async {
    deleted.add('$type:$id');
    snapshot = CeliaMemorySnapshot(
      facts: snapshot.facts.where((fact) => fact.id != id).toList(),
      episodes: snapshot.episodes.where((episode) => episode.id != id).toList(),
    );
  }

  @override
  Future<void> clearAll() async {
    cleared = true;
    snapshot = const CeliaMemorySnapshot();
  }
}

Widget _wrap(MemoryService service) {
  return ChangeNotifierProvider(
    create: (_) => ThemeProvider(),
    child: MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: MemoryScreen(service: service),
    ),
  );
}

void main() {
  testWidgets('shows remembered facts and conversation summaries', (tester) async {
    final service = _FakeMemoryService(
      const CeliaMemorySnapshot(
        facts: [
          CeliaMemoryFact(
            id: 'f1',
            category: 'schedule',
            fact: 'Trains after work',
            source: 'explicit',
          ),
          CeliaMemoryFact(
            id: 'f2',
            category: 'equipment',
            fact: 'Only has dumbbells at home',
          ),
        ],
        episodes: [
          CeliaMemoryEpisode(
            id: 'e1',
            mode: 'avatar',
            summary: 'Asked Celia for a short core session.',
          ),
        ],
      ),
    );

    await tester.pumpWidget(_wrap(service));
    await tester.pumpAndSettle();

    expect(find.text('Trains after work'), findsOneWidget);
    expect(find.text('Remembered · schedule'), findsOneWidget);
    expect(find.text('Only has dumbbells at home'), findsOneWidget);
    expect(find.text('Remembered · equipment'), findsOneWidget);
    expect(find.text('Asked Celia for a short core session.'), findsOneWidget);
    expect(find.text('From Avatar Mode'), findsOneWidget);
  });

  testWidgets('shows the empty state when nothing is remembered', (tester) async {
    await tester.pumpWidget(_wrap(_FakeMemoryService(const CeliaMemorySnapshot())));
    await tester.pumpAndSettle();

    expect(find.text('Celia has not saved any memories yet.'), findsOneWidget);
  });
}
