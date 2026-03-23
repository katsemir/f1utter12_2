import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/note.dart';
import '../providers/notes_provider.dart';
import '../widgets/note_form_widget.dart';

class NoteFormScreen extends StatelessWidget {
  const NoteFormScreen({super.key, this.note});

  final Note? note;

  bool get isEdit => note != null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Note' : 'Create Note'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: NoteFormWidget(
          initialTitle: note?.title ?? '',
          initialBody: note?.body ?? '',
          onSave: (title, body) {
            final provider = context.read<NotesProvider>();
            if (isEdit) {
              provider.updateNote(note!.id, title: title, body: body);
            } else {
              provider.addNote(title: title, body: body);
            }
            Navigator.of(context).pop();
          },
        ),
      ),
    );
  }
}
