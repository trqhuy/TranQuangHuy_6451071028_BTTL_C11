import 'package:flutter/material.dart';
import '../views/task_list_screen.dart';

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'To-do List + JSON Backup',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const TaskListScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}