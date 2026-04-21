import 'package:flutter/material.dart';
import '../views/note_list_screen.dart';

class NoteApp extends StatelessWidget {
  const NoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ứng dụng Ghi chú - SQLite CRUD',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const NoteListScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}