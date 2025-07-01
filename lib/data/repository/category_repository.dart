import 'package:expense_tracking/models/category.dart';

abstract class CategoryRepository {
  Future<void> addCategory(Category category);
  Future<List<Category>> getCategories();
  Future<void> updateCategory(Category category);
  Future<void> deleteCategory(int id);
  Future<Category> getCategoryById(int id);
}
