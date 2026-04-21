import 'package:flutter/material.dart';
import '../models/note.dart';

class NoteTileWidget extends StatelessWidget {
  final Note note;
  final VoidCallback onTap;

  const NoteTileWidget({super.key, required this.note, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.note),
      title: Text(
        note.title,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        note.content,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      onTap: onTap,
      trailing: const Icon(Icons.chevron_right),
    );
  }
}