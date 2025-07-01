import 'package:expense_tracking/models/category.dart';
import 'package:flutter/material.dart';

import 'package:expense_tracking/ui/provider/async_value.dart';
import 'package:expense_tracking/data/repository/category_repository.dart';

class CategoryProvider extends ChangeNotifier {
  final CategoryRepository repository;

  late AsyncValue<List<Category>> categories;

  CategoryProvider({required this.repository}) {
    categories = AsyncValue.loading();
    fetchCategories();
  }

  Future<void> fetchCategories() async {
    categories = AsyncValue.loading();
    notifyListeners();

    try {
      List<Category> data = await repository.getCategories();

      categories = AsyncValue.success(data);
    } catch (e) {
      categories = AsyncValue.error(e);
    }

    notifyListeners();
  }

  Future<void> addCategory(Category category) async {
    try {
      await repository.addCategory(category);

      await fetchCategories();
    } catch (e) {
      categories = AsyncValue.error(e);
      rethrow;
    }

    notifyListeners();
  }

  Future<void> deleteCategory(int id) async {
    try {
      await repository.deleteCategory(id);

      await fetchCategories();
    } catch (e) {
      categories = AsyncValue.error(e);
    }

    notifyListeners();
  }

  Future<void> updateCategory(Category category) async {
    try {
      await repository.updateCategory(category);

      await fetchCategories();
    } catch (e) {
      categories = AsyncValue.error(e);
    }

    notifyListeners();
  }

  Future<Category> getCategoryById(int id) async {
    try {
      return await repository.getCategoryById(id);
    } catch (e) {
      throw Exception(e);
    }
  }
}
