import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/note.dart';
import '../providers/notes_provider.dart';
import '../widgets/note_card.dart';
import 'note_form_screen.dart';

class NoteListScreen extends StatelessWidget {
  const NoteListScreen({super.key});

  void _openCreate(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const NoteFormScreen(),
      ),
    );
  }

  void _openEdit(BuildContext context, Note note) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => NoteFormScreen(note: note),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final notes = context.watch<NotesProvider>().notes;

    return Scaffold(
      appBar: AppBar(title: const Text('My Notes')),
      body: notes.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.note_alt_outlined, size: 64),
                  SizedBox(height: 12),
                  Text(
                    'No notes yet',
                    key: Key('emptyStateText'),
                  ),
                ],
              ),
            )
          : ListView.builder(
              key: const Key('notesList'),
              itemCount: notes.length,
              itemBuilder: (context, index) {
                final note = notes[index];
                return NoteCard(
                  note: note,
                  onTap: () => _openEdit(context, note),
                  onEdit: () => _openEdit(context, note),
                  onDelete: () => context.read<NotesProvider>().deleteNote(note.id),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        key: const Key('addNoteFab'),
        onPressed: () => _openCreate(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}
