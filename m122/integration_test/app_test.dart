import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:integration_test/integration_test.dart';
import 'package:m122/core/di/injection.dart';
import 'package:m122/features/notes/presentation/widgets/empty_state.dart';
import 'package:m122/features/notes/presentation/widgets/note_card.dart';
import 'package:m122/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Notes app full flow', () {
    testWidgets('create note → edit → verify changes → delete → list empty',
        (WidgetTester tester) async {
      await configureDependencies();
      runApp(
        const ProviderScope(
          child: app.NotesApp(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(EmptyState), findsOneWidget);

      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextFormField).first, 'My First Note');
      await tester.enterText(
        find.byType(TextFormField).last,
        'This is the body of my first note with enough characters.',
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(find.text('My First Note'), findsOneWidget);
      expect(find.byType(NoteCard), findsOneWidget);

      await tester.tap(find.byType(NoteCard));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextFormField).first, 'My Edited Note');
      await tester.enterText(
        find.byType(TextFormField).last,
        'Edited body content with more than ten characters here.',
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(find.text('My Edited Note'), findsOneWidget);

      await tester.longPress(find.byType(ListTile));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();

      expect(find.byType(EmptyState), findsOneWidget);
      expect(find.byType(NoteCard), findsNothing);
    });
  });
}
