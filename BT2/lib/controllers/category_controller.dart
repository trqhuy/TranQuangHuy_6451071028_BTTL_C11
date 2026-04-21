import '../models/category.dart';
import '../utils/database_helper.dart';

class CategoryController {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<List<Category>> getAllCategories() async {
    final List<Map<String, dynamic>> maps = await _dbHelper.queryAllCategories();
    return List.generate(maps.length, (i) => Category.fromMap(maps[i]));
  }

  Future<int> addCategory(Category category) async {
    return await _dbHelper.insertCategory(category.toMap());
  }

  Future<int> deleteCategory(int id) async {
    return await _dbHelper.deleteCategory(id);
  }
}