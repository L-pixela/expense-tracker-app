import 'package:expense_tracking/data/data/dummy_data/category_dummy.dart';
import 'package:expense_tracking/data/repository/category_repository.dart';
import 'package:expense_tracking/models/category.dart';

class MockCategoryRepo implements CategoryRepository {
  final List<Category> categories = List.from(dummyCategories);

  @override
  Future<List<Category>> getCategories() async {
    return categories;
  }

  @override
  Future<void> addCategory(Category category) async {
    categories.add(category);
  }

  @override
  Future<void> updateCategory(Category category) async {
    final index = categories.indexWhere((e) => e.id == category.id);
    if (index != -1) {
      categories[index] = category;
    }
  }

  @override
  Future<void> deleteCategory(int id) async {
    categories.removeWhere((e) => e.id == id);
  }

  @override
  Future<Category> getCategoryById(int id) async {
    final data = categories.where((e) => e.id == id);
    return data.first;
  }
}
