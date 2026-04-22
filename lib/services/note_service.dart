import 'package:flutter/material.dart';
import 'package:smart_note_app/models/note.dart';

class NoteService {
  static const List<Color> noteColors = [];

  final List<Note> notes = [
    Note(
      id: '1',
      title: "Reunion de projet",
      content:
          "Reunion avec l'equipe mardi a 14h. Preparer la presentation du sprint et les maquettes de l'interface.",
      createdAt: DateTime.now(),
      color: Colors.yellow,
    ),
  ];
}
