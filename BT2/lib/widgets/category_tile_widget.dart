import 'package:flutter/material.dart';
import '../models/category.dart';

class CategoryTileWidget extends StatelessWidget {
  final Category category;
  final VoidCallback onDelete;

  const CategoryTileWidget({super.key, required this.category, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.folder),
      title: Text(category.name),
      trailing: IconButton(
        icon: const Icon(Icons.delete, color: Colors.red),
        onPressed: onDelete,
      ),
    );
  }
}