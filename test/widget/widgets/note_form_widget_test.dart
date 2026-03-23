import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:f1utter12_2/widgets/note_form_widget.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    home: Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: child,
      ),
    ),
  );
}

void main() {
  group('NoteFormWidget', () {
    testWidgets('shows title required validation error when title is empty', (
        tester,
        ) async {
      await tester.pumpWidget(_wrap(NoteFormWidget(onSave: (_, __) {})));

      await tester.enterText(find.byKey(const Key('titleField')), 'A');
      await tester.pump();

      await tester.enterText(find.byKey(const Key('titleField')), '');
      await tester.pump();

      await tester.tap(find.byKey(const Key('bodyField')));
      await tester.pumpAndSettle();

      expect(find.text('Title is required'), findsOneWidget);
    });

    testWidgets('shows body validation error when body is shorter than 10', (
        tester,
        ) async {
      await tester.pumpWidget(_wrap(NoteFormWidget(onSave: (_, __) {})));

      await tester.enterText(find.byKey(const Key('titleField')), 'My title');
      await tester.enterText(find.byKey(const Key('bodyField')), 'short');
      await tester.pump();

      await tester.tap(find.byKey(const Key('titleField')));
      await tester.pumpAndSettle();

      expect(find.text('Body must be at least 10 characters'), findsOneWidget);
    });

    testWidgets('save button is disabled when form is invalid', (
        tester,
        ) async {
      await tester.pumpWidget(_wrap(NoteFormWidget(onSave: (_, __) {})));

      final button = tester.widget<ElevatedButton>(
        find.byKey(const Key('saveButton')),
      );

      expect(button.onPressed, isNull);
      expect(find.byIcon(Icons.save), findsOneWidget);
    });

    testWidgets('save button is enabled when form is valid', (tester) async {
      await tester.pumpWidget(_wrap(NoteFormWidget(onSave: (_, __) {})));

      await tester.enterText(find.byKey(const Key('titleField')), 'Valid title');
      await tester.enterText(
        find.byKey(const Key('bodyField')),
        'This body has enough text',
      );
      await tester.pump();

      final button = tester.widget<ElevatedButton>(
        find.byKey(const Key('saveButton')),
      );

      expect(button.onPressed, isNotNull);
    });

    testWidgets('save submits when form data is valid', (tester) async {
      String? savedTitle;
      String? savedBody;

      await tester.pumpWidget(
        _wrap(
          NoteFormWidget(
            onSave: (title, body) {
              savedTitle = title;
              savedBody = body;
            },
          ),
        ),
      );

      await tester.enterText(find.byKey(const Key('titleField')), 'Valid title');
      await tester.enterText(
        find.byKey(const Key('bodyField')),
        'This body has enough text',
      );
      await tester.pump();

      expect(
        tester
            .widget<ElevatedButton>(find.byKey(const Key('saveButton')))
            .onPressed,
        isNotNull,
      );

      await tester.tap(find.byKey(const Key('saveButton')));
      await tester.pumpAndSettle();

      expect(savedTitle, 'Valid title');
      expect(savedBody, 'This body has enough text');
    });

    testWidgets('character counter updates for body field', (tester) async {
      await tester.pumpWidget(_wrap(NoteFormWidget(onSave: (_, __) {})));

      await tester.enterText(find.byKey(const Key('bodyField')), '1234567890');
      await tester.pump();

      expect(find.text('10 chars'), findsOneWidget);
    });
  });
}