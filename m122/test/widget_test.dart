import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:m122/core/di/injection.dart';
import 'package:m122/main.dart' as app;

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await configureDependencies();
    await tester.pumpWidget(
      const ProviderScope(
        child: app.NotesApp(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Notes'), findsOneWidget);
  });
}
