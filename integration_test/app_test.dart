import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:f1utter12_2/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('full note flow: create, edit, verify, delete', (tester) async {
    app.main();
    await tester.pumpAndSettle();

    expect(find.text('No notes yet'), findsOneWidget);

    await tester.tap(find.byKey(const Key('addNoteFab')));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('titleField')), 'Test note');
    await tester.enterText(
      find.byKey(const Key('bodyField')),
      'This is the original body for integration testing.',
    );
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('saveButton')), findsOneWidget);
    await tester.tap(find.byKey(const Key('saveButton')));
    await tester.pumpAndSettle();

    expect(find.text('Test note'), findsOneWidget);
    expect(find.text('No notes yet'), findsNothing);
    expect(find.textContaining('This is the original body'), findsOneWidget);

    await tester.tap(find.text('Test note'));
    await tester.pumpAndSettle();

    expect(find.text('Edit Note'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('titleField')), 'Test note');
    await tester.enterText(
      find.byKey(const Key('bodyField')),
      'Updated body text for integration test verification.',
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('saveButton')));
    await tester.pumpAndSettle();

    expect(find.text('Test note'), findsOneWidget);
    expect(find.textContaining('Updated body text for integration test'), findsOneWidget);
    expect(find.textContaining('This is the original body'), findsNothing);

    expect(find.byType(Dismissible), findsOneWidget);
    await tester.drag(find.byType(Dismissible), const Offset(500, 0));
    await tester.pumpAndSettle();

    expect(find.text('Delete'), findsOneWidget);
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();

    expect(find.text('No notes yet'), findsOneWidget);
    expect(find.text('Test note'), findsNothing);
  });
}