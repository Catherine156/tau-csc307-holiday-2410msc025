import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/note.dart';

class NoteStorage {
  Future<List<Note>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final text = prefs.getString('notes');
    if (text == null) return [];
    final List data = jsonDecode(text);
    return data.map((item) => Note.fromJson(item)).toList();
  }

  Future<void> save(List<Note> notes) async {
    final prefs = await SharedPreferences.getInstance();
    final data = notes.map((note) => note.toJson()).toList();
    await prefs.setString('notes', jsonEncode(data));
  }
}
