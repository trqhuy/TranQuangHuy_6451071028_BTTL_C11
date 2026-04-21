import 'package:flutter/material.dart';
import 'apps/note_app.dart';

void main() {
  // Ensure binding initialized before any async or platform calls
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const NoteApp());
}