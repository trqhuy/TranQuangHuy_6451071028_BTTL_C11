import '../models/note.dart';
import '../utils/database_helper.dart';

class NoteController {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<List<Note>> getNotesWithCategory({int? categoryFilterId}) async {
    final List<Map<String, dynamic>> maps = await _dbHelper.getNotesWithCategory(
      categoryFilterId: categoryFilterId,
    );
    return List.generate(maps.length, (i) => Note.fromMap(maps[i]));
  }

  Future<int> addNote(Note note) async {
    return await _dbHelper.insertNote(note.toMap());
  }

  Future<int> updateNote(Note note) async {
    return await _dbHelper.updateNote(note.toMap());
  }

  Future<int> deleteNote(int id) async {
    return await _dbHelper.deleteNote(id);
  }
}