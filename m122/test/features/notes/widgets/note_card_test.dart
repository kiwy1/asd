import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m122/features/notes/domain/entities/note_entity.dart';
import 'package:m122/features/notes/presentation/widgets/note_card.dart';

void main() {
  group('NoteCard', () {
    final note = NoteEntity(
      id: '1',
      title: 'Test Note Title',
      body: 'This is a body that is longer than fifty characters so we can check the preview is truncated correctly here.',
      updatedAt: DateTime(2025, 3, 14, 10, 30),
    );

    testWidgets('displays title', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: NoteCard(
              note: note,
              onTap: () {},
            ),
          ),
        ),
      );

      expect(find.text('Test Note Title'), findsOneWidget);
    });

    testWidgets('displays preview of first 50 characters', (WidgetTester tester) async {
      const shortBody = 'Short body preview text';
      final shortNote = NoteEntity(
        id: '2',
        title: 'Short',
        body: shortBody,
        updatedAt: DateTime(2025, 3, 14),
      );
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: NoteCard(
              note: shortNote,
              onTap: () {},
            ),
          ),
        ),
      );
      expect(find.text(shortBody), findsOneWidget);
    });

    testWidgets('truncates body over 50 chars with ellipsis', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: NoteCard(note: note, onTap: () {}),
          ),
        ),
      );
      expect(find.text('Test Note Title'), findsOneWidget);
      expect(note.bodyPreview.length, 53);
      expect(note.bodyPreview.endsWith('...'), isTrue);
    });

    testWidgets('displays date', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: NoteCard(
              note: NoteEntity(
                id: '1',
                title: 'Note',
                body: 'Body with enough length for validation.',
                updatedAt: DateTime(2025, 3, 14),
              ),
              onTap: () {},
            ),
          ),
        ),
      );

      expect(find.text('14.03.2025'), findsOneWidget);
    });

    testWidgets('long press shows options Edit and Delete',
        (WidgetTester tester) async {
      NoteCardOption? selectedOption;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: NoteCard(
              note: note,
              onTap: () {},
              onLongPressOptions: (option) => selectedOption = option,
            ),
          ),
        ),
      );

      await tester.longPress(find.byType(ListTile));
      await tester.pumpAndSettle();

      expect(find.text('Edit'), findsOneWidget);
      expect(find.text('Delete'), findsOneWidget);

      await tester.tap(find.text('Edit'));
      await tester.pumpAndSettle();
      expect(selectedOption, NoteCardOption.edit);

      selectedOption = null;
      await tester.longPress(find.byType(ListTile));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();
      expect(selectedOption, NoteCardOption.delete);
    });

    testWidgets('swipe right shows delete confirmation', (WidgetTester tester) async {
      var deleteCalled = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: NoteCard(
              note: note,
              onTap: () {},
              onSwipeDelete: () => deleteCalled = true,
            ),
          ),
        ),
      );

      await tester.drag(find.byType(Dismissible), const Offset(500, 0));
      await tester.pumpAndSettle();

      expect(find.text('Delete note?'), findsOneWidget);
      expect(find.text('This note will be permanently deleted.'), findsOneWidget);

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(deleteCalled, isFalse);

      await tester.drag(find.byType(Dismissible), const Offset(500, 0));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();
      expect(deleteCalled, isTrue);
    });
  });
}
