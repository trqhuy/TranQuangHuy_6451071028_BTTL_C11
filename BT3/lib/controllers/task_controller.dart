import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/task.dart';
import '../utils/database_helper.dart';

class TaskController {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<List<Task>> getAllTasks() async {
    final List<Map<String, dynamic>> maps = await _dbHelper.queryAll();
    return List.generate(maps.length, (i) => Task.fromMap(maps[i]));
  }

  Future<int> addTask(Task task) async {
    return await _dbHelper.insert(task.toMap());
  }

  Future<int> updateTask(Task task) async {
    return await _dbHelper.update(task.toMap());
  }

  Future<int> deleteTask(int id) async {
    return await _dbHelper.delete(id);
  }

  // === EXPORT TO JSON ===
  Future<String> exportToJson() async {
    final tasks = await getAllTasks();
    final List<Map<String, dynamic>> taskList = tasks.map((task) => {
      'id': task.id,
      'title': task.title,
      'isDone': task.isDone,
    }).toList();

    final String jsonStr = jsonEncode(taskList);

    final Directory directory = await getApplicationDocumentsDirectory();
    final File file = File('${directory.path}/tasks_backup.json');
    await file.writeAsString(jsonStr);

    return file.path; // trả về đường dẫn để hiển thị SnackBar
  }

  // === IMPORT FROM JSON ===
  Future<void> importFromJson() async {
    final Directory directory = await getApplicationDocumentsDirectory();
    final File file = File('${directory.path}/tasks_backup.json');

    if (!await file.exists()) {
      throw Exception('Không tìm thấy file tasks_backup.json');
    }

    final String jsonStr = await file.readAsString();
    final List<dynamic> jsonList = jsonDecode(jsonStr);

    // Xóa hết dữ liệu cũ rồi import mới (theo yêu cầu "ghi lại")
    await _dbHelper.deleteAll();

    for (var item in jsonList) {
      final task = Task(
        title: item['title'],
        isDone: item['isDone'] ?? false,
      );
      await addTask(task);
    }
  }
}