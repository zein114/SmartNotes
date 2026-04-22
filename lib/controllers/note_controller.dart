import 'package:flutter/material.dart';
import 'package:smart_note_app/models/note.dart';
import 'package:smart_note_app/services/note_service.dart';

class NoteController extends ChangeNotifier {
  final NoteService _service;

  NoteController(this._service);

  List<Note> get notes => _service.notes;
}
