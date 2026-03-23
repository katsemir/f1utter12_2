import 'package:flutter/foundation.dart';

import '../models/note.dart';

class NotesProvider extends ChangeNotifier {
  NotesProvider({List<Note>? initialNotes})
      : _notes = List<Note>.from(initialNotes ?? <Note>[]);

  final List<Note> _notes;

  List<Note> get notes => List<Note>.unmodifiable(_notes);

  void addNote({required String title, required String body}) {
    _notes.insert(
      0,
      Note(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: title,
        body: body,
        createdAt: DateTime.now(),
      ),
    );
    notifyListeners();
  }

  void updateNote(String id, {required String title, required String body}) {
    final index = _notes.indexWhere((note) => note.id == id);
    if (index == -1) return;

    _notes[index] = _notes[index].copyWith(title: title, body: body);
    notifyListeners();
  }

  void deleteNote(String id) {
    _notes.removeWhere((note) => note.id == id);
    notifyListeners();
  }
}
