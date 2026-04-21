import '../models/note.dart';
import '../utils/database_helper.dart';

class NoteController {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<List<Note>> getAllNotes() async {
    final List<Map<String, dynamic>> maps = await _dbHelper.queryAll();
    return List.generate(maps.length, (i) => Note.fromMap(maps[i]));
  }

  Future<int> addNote(Note note) async {
    return await _dbHelper.insert(note.toMap());
  }

  Future<int> updateNote(Note note) async {
    return await _dbHelper.update(note.toMap());
  }

  Future<int> deleteNote(int id) async {
    return await _dbHelper.delete(id);
  }
}