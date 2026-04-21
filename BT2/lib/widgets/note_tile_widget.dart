import 'package:flutter/material.dart';
import '../models/note.dart';

class NoteTileWidget extends StatelessWidget {
  final Note note;
  final VoidCallback onTap;

  const NoteTileWidget({super.key, required this.note, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.note_alt),
      title: Text(note.title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(note.content, maxLines: 2, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 4),
          Text(
            'Danh mục: ${note.categoryName ?? "Không xác định"}',
            style: const TextStyle(fontSize: 12, color: Colors.indigo),
          ),
        ],
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}