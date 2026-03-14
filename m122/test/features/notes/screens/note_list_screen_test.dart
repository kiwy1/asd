import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m122/features/notes/domain/entities/note_entity.dart';
import 'package:m122/features/notes/domain/repositories/notes_repository.dart';
import 'package:m122/features/notes/presentation/providers/notes_provider.dart';
import 'package:m122/features/notes/presentation/screens/note_list_screen.dart';
import 'package:m122/features/notes/presentation/widgets/empty_state.dart';
import 'package:m122/features/notes/presentation/widgets/note_card.dart';
import '../../../helpers/fake_notes_repository.dart';

void main() {
  group('NoteListScreen', () {
    late FakeNotesRepository fakeRepo;

    setUp(() {
      fakeRepo = FakeNotesRepository();
    });

    Widget buildScreen(NotesRepository repo) {
      return ProviderScope(
        overrides: [
          notesRepositoryProvider.overrideWithValue(repo),
        ],
        child: const MaterialApp(
          home: NoteListScreen(),
        ),
      );
    }

    testWidgets('shows EmptyState when there are no notes',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildScreen(fakeRepo));
      await tester.pumpAndSettle();

      expect(find.byType(EmptyState), findsOneWidget);
    });

    testWidgets('shows list of notes when data is present',
        (WidgetTester tester) async {
      fakeRepo = FakeNotesRepository([
        NoteEntity(
          id: '1',
          title: 'First Note',
          body: 'First note body with enough characters here',
          updatedAt: DateTime(2025, 1, 15),
        ),
        NoteEntity(
          id: '2',
          title: 'Second Note',
          body: 'Second note body content here',
          updatedAt: DateTime(2025, 1, 14),
        ),
      ]);

      await tester.pumpWidget(buildScreen(fakeRepo));
      await tester.pumpAndSettle();

      expect(find.byType(EmptyState), findsNothing);
      expect(find.byType(NoteCard), findsNWidgets(2));
      expect(find.text('First Note'), findsOneWidget);
      expect(find.text('Second Note'), findsOneWidget);
      expect(find.text('First note body with enough characters here'), findsOneWidget);
    });

    testWidgets('each note is ListTile with title and preview body',
        (WidgetTester tester) async {
      fakeRepo = FakeNotesRepository([
        NoteEntity(
          id: '1',
          title: 'Note Title',
          body: 'Body preview in list.',
          updatedAt: DateTime(2025, 1, 1),
        ),
      ]);

      await tester.pumpWidget(buildScreen(fakeRepo));
      await tester.pumpAndSettle();

      expect(find.byType(ListTile), findsOneWidget);
      expect(find.text('Note Title'), findsOneWidget);
      expect(find.text('Body preview in list.'), findsOneWidget);
    });

    testWidgets('FAB is present', (WidgetTester tester) async {
      await tester.pumpWidget(buildScreen(fakeRepo));
      await tester.pumpAndSettle();

      expect(find.byType(FloatingActionButton), findsOneWidget);
      expect(find.byIcon(Icons.add), findsOneWidget);
    });
  });
}
