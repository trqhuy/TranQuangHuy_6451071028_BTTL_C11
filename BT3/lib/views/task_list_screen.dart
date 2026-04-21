import 'package:flutter/material.dart';
import '../controllers/task_controller.dart';
import '../models/task.dart';
import '../widgets/task_tile_widget.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  final TaskController _controller = TaskController();
  List<Task> _tasks = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    setState(() {
      _isLoading = true;
    });
    final tasks = await _controller.getAllTasks();
    setState(() {
      _tasks = tasks;
      _isLoading = false;
    });
  }

  Future<void> _exportToJson() async {
    try {
      final path = await _controller.exportToJson();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Đã xuất dữ liệu ra file: $path')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Lỗi khi xuất JSON: $e')),
      );
    }
  }

  Future<void> _importFromJson() async {
    try {
      await _controller.importFromJson();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Đã nhập dữ liệu từ file JSON')),
      );
      _loadTasks();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Lỗi khi nhập JSON: $e')),
      );
    }
  }

  void _showAddTaskDialog() {
    final TextEditingController textController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Thêm công việc'),
        content: TextField(
          controller: textController,
          decoration: const InputDecoration(hintText: 'Nhập tên công việc'),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Hủy'),
          ),
          TextButton(
            onPressed: () async {
              if (textController.text.isNotEmpty) {
                await _controller.addTask(Task(title: textController.text));
                if (mounted) Navigator.pop(context);
                _loadTasks();
              }
            },
            child: const Text('Thêm'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('To-do List'),
        actions: [
          IconButton(
            icon: const Icon(Icons.upload_file),
            tooltip: 'Export JSON',
            onPressed: _exportToJson,
          ),
          IconButton(
            icon: const Icon(Icons.file_download),
            tooltip: 'Import JSON',
            onPressed: _importFromJson,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _tasks.isEmpty
          ? const Center(
        child: Text(
          'Chưa có công việc nào.\nNhấn nút + để thêm.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18, color: Colors.grey),
        ),
      )
          : ListView.builder(
        itemCount: _tasks.length,
        itemBuilder: (context, index) {
          final task = _tasks[index];
          return TaskTileWidget(
            task: task,
            onToggle: (bool? value) async {
              final updatedTask = Task(
                id: task.id,
                title: task.title,
                isDone: value ?? false,
              );
              await _controller.updateTask(updatedTask);
              _loadTasks();
            },
            onDelete: () async {
              await _controller.deleteTask(task.id!);
              _loadTasks();
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTaskDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
