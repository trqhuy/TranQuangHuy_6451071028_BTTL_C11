import 'package:flutter/material.dart';
import '../views/note_list_screen.dart';

class NoteApp extends StatelessWidget {
  const NoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ghi chú có Danh mục - SQLite FK',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const NoteListScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}