import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:f1utter12_2/models/note.dart';
import 'package:f1utter12_2/providers/notes_provider.dart';
import 'package:f1utter12_2/screens/note_list_screen.dart';
import 'package:provider/provider.dart';

Widget _buildApp(NotesProvider provider) {
  return ChangeNotifierProvider<NotesProvider>.value(
    value: provider,
    child: const MaterialApp(home: NoteListScreen()),
  );
}

void main() {
  group('NoteListScreen', () {
    testWidgets('shows empty state when there are no notes', (tester) async {
      await tester.pumpWidget(_buildApp(NotesProvider()));

      expect(find.byKey(const Key('emptyStateText')), findsOneWidget);
      expect(find.text('No notes yet'), findsOneWidget);
      expect(find.byType(ListView), findsNothing);
    });

    testWidgets('shows list of notes when data exists', (tester) async {
      final provider = NotesProvider(
        initialNotes: [
          Note(
            id: '1',
            title: 'First',
            body: 'This is the first note body',
            createdAt: DateTime(2026, 3, 23),
          ),
          Note(
            id: '2',
            title: 'Second',
            body: 'This is the second note body',
            createdAt: DateTime(2026, 3, 23),
          ),
        ],
      );

      await tester.pumpWidget(_buildApp(provider));

      expect(find.byKey(const Key('notesList')), findsOneWidget);
      expect(find.text('First'), findsOneWidget);
      expect(find.text('Second'), findsOneWidget);
      expect(find.byType(ListTile), findsNWidgets(2));
    });

    testWidgets('floating action button is present', (tester) async {
      await tester.pumpWidget(_buildApp(NotesProvider()));

      expect(find.byKey(const Key('addNoteFab')), findsOneWidget);
      expect(find.byIcon(Icons.add), findsOneWidget);
    });

    testWidgets('tap on note opens edit screen', (tester) async {
      final provider = NotesProvider(
        initialNotes: [
          Note(
            id: '1',
            title: 'Tap me',
            body: 'This note body is definitely long enough',
            createdAt: DateTime(2026, 3, 23),
          ),
        ],
      );

      await tester.pumpWidget(_buildApp(provider));
      await tester.tap(find.text('Tap me'));
      await tester.pumpAndSettle();

      expect(find.text('Edit Note'), findsOneWidget);
      expect(find.byKey(const Key('titleField')), findsOneWidget);
    });
  });
}
