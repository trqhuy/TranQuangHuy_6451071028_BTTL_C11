import 'package:flutter/material.dart';
import '../controllers/note_controller.dart';
import '../controllers/category_controller.dart';
import '../models/note.dart';
import '../models/category.dart';
import '../widgets/note_tile_widget.dart';
import 'note_form_screen.dart';
import 'category_management_screen.dart';

class NoteListScreen extends StatefulWidget {
  const NoteListScreen({super.key});

  @override
  State<NoteListScreen> createState() => _NoteListScreenState();
}

class _NoteListScreenState extends State<NoteListScreen> {
  final NoteController _noteController = NoteController();
  final CategoryController _categoryController = CategoryController();

  List<Note> _notes = [];
  List<Category> _categories = [];
  String _currentFilter = 'all';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    _categories = await _categoryController.getAllCategories();
    await _loadNotes();
    setState(() => _isLoading = false);
  }

  Future<void> _loadNotes() async {
    int? filterId = _currentFilter == 'all' ? null : int.tryParse(_currentFilter);
    _notes = await _noteController.getNotesWithCategory(categoryFilterId: filterId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ghi chú theo danh mục'),
        actions: [
          IconButton(
            icon: const Icon(Icons.category),
            tooltip: 'Quản lý danh mục',
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CategoryManagementScreen()),
              );
              _loadData(); // refresh cả danh sách và bộ lọc
            },
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
        children: [
          // === DROPDOWN LỌC ===
          Padding(
            padding: const EdgeInsets.all(12),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: DropdownButton<String>(
                  value: _currentFilter,
                  isExpanded: true,
                  items: [
                    const DropdownMenuItem(value: 'all', child: Text('Tất cả ghi chú')),
                    ..._categories.map((cat) => DropdownMenuItem(
                      value: cat.id.toString(),
                      child: Text(cat.name),
                    )),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _currentFilter = value);
                      _loadNotes().then((_) => setState(() {}));
                    }
                  },
                ),
              ),
            ),
          ),
          // === DANH SÁCH ===
          Expanded(
            child: _notes.isEmpty
                ? const Center(
              child: Text(
                'Chưa có ghi chú nào.\nHãy tạo danh mục và thêm ghi chú!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: _notes.length,
              itemBuilder: (context, index) {
                final note = _notes[index];
                return Card(
                  child: NoteTileWidget(
                    note: note,
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => NoteFormScreen(note: note)),
                      );
                      _loadData();
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const NoteFormScreen()),
          );
          _loadData();
        },
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: Container(
        color: Colors.indigo[50],
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: const Text(
          'Trần Quang Huy - 6451071028',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.indigo),
        ),
      ),
    );
  }
}