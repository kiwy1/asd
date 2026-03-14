import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m122/features/notes/domain/entities/note_entity.dart';
import 'package:m122/features/notes/presentation/widgets/note_form_widget.dart';

void main() {
  group('NoteFormWidget', () {
    testWidgets('shows title required error when title is empty',
        (WidgetTester tester) async {
      String? savedTitle;
      String? savedBody;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: NoteFormWidget(
              onSave: (t, b) {
                savedTitle = t;
                savedBody = b;
              },
            ),
          ),
        ),
      );

      await tester.enterText(find.byType(TextFormField).first, '');
      await tester.enterText(find.byType(TextFormField).last, 'Exactly ten!!');
      await tester.pump();

      final formField = tester.widget<TextFormField>(find.byType(TextFormField).first);
      final validator = formField.validator;
      expect(validator!(''), 'Title is required');
      expect(validator('  '), 'Title is required');
      expect(validator('a'), isNull);
    });

    testWidgets('body must be at least 10 characters', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: NoteFormWidget(onSave: (_, __) {}),
          ),
        ),
      );

      final bodyField = tester.widgetList<TextFormField>(find.byType(TextFormField)).last;
      final validator = bodyField.validator;
      expect(validator!(''), isNotNull);
      expect(validator('short'), isNotNull);
      expect(validator('Exactly 10!'), isNull);
      expect(validator('1234567890'), isNull);
    });

    testWidgets('Save button is disabled when data is invalid',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: NoteFormWidget(onSave: (_, __) {}),
          ),
        ),
      );

      expect(tester.widget<FilledButton>(find.byType(FilledButton)).onPressed, isNull);

      await tester.enterText(find.byType(TextFormField).first, 'Title');
      await tester.enterText(find.byType(TextFormField).last, 'Short');
      await tester.pump();

      expect(tester.widget<FilledButton>(find.byType(FilledButton)).onPressed, isNull);

      await tester.enterText(find.byType(TextFormField).last, 'Long enough body here');
      await tester.pump();

      expect(tester.widget<FilledButton>(find.byType(FilledButton)).onPressed, isNotNull);
    });

    testWidgets('Save button is active when title and body are valid',
        (WidgetTester tester) async {
      String? savedTitle;
      String? savedBody;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: NoteFormWidget(
              onSave: (t, b) {
                savedTitle = t;
                savedBody = b;
              },
            ),
          ),
        ),
      );

      await tester.enterText(find.byType(TextFormField).first, 'My Note');
      await tester.enterText(find.byType(TextFormField).last, 'Body with at least ten chars');
      await tester.pump();

      await tester.tap(find.text('Save'));
      await tester.pump();

      expect(savedTitle, 'My Note');
      expect(savedBody, 'Body with at least ten chars');
    });

    testWidgets('shows character counter for body field',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: NoteFormWidget(onSave: (_, __) {}),
          ),
        ),
      );

      expect(find.text('0 characters'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField).last, 'Hi');
      await tester.pump();
      expect(find.text('2 characters'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField).last, 'Hello world');
      await tester.pump();
      expect(find.text('11 characters'), findsOneWidget);
    });

    testWidgets('prefills when initialNote is provided',
        (WidgetTester tester) async {
      final note = NoteEntity(
        id: '1',
        title: 'Initial Title',
        body: 'Initial body content here',
        updatedAt: DateTime(2025, 1, 1),
      );
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: NoteFormWidget(
              initialNote: note,
              onSave: (_, __) {},
            ),
          ),
        ),
      );

      expect(find.text('Initial Title'), findsOneWidget);
      expect(find.text('Initial body content here'), findsOneWidget);
    });
  });
}
