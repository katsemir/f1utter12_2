import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:f1utter12_2/models/note.dart';
import 'package:f1utter12_2/widgets/note_card.dart';

Widget _build(Note note, {VoidCallback? onDelete, VoidCallback? onEdit}) {
  return MaterialApp(
    home: Scaffold(
      body: NoteCard(
        note: note,
        onTap: () {},
        onEdit: onEdit ?? () {},
        onDelete: onDelete ?? () {},
      ),
    ),
  );
}

void main() {
  group('NoteCard', () {
    final note = Note(
      id: '1',
      title: 'Shopping',
      body: 'This is a very long note body intended to be longer than fifty characters for preview testing.',
      createdAt: DateTime(2026, 3, 23),
    );

    testWidgets('renders title preview and date', (tester) async {
      await tester.pumpWidget(_build(note));

      expect(find.text('Shopping'), findsOneWidget);
      expect(find.text('This is a very long note body intended to be longe...'), findsOneWidget);
      expect(find.text('23.03.2026'), findsOneWidget);
    });

    testWidgets('long press shows edit and delete options', (tester) async {
      await tester.pumpWidget(_build(note));

      await tester.longPress(find.byType(ListTile));
      await tester.pumpAndSettle();

      expect(find.text('Edit'), findsOneWidget);
      expect(find.text('Delete'), findsOneWidget);
      expect(find.byIcon(Icons.edit), findsOneWidget);
      expect(find.byIcon(Icons.delete), findsNWidgets(1));
    });

    testWidgets('swipe right asks for delete confirmation', (tester) async {
      await tester.pumpWidget(_build(note));

      await tester.drag(find.byType(Dismissible), const Offset(500, 0));
      await tester.pumpAndSettle();

      expect(find.text('Delete note?'), findsOneWidget);
      expect(find.text('Are you sure you want to delete this note?'), findsOneWidget);
    });
  });
}
