import 'package:expense_tracking/models/category.dart';
import 'package:flutter/material.dart';

import 'package:expense_tracking/ui/provider/async_value.dart';
import 'package:expense_tracking/data/repository/category_repository.dart';
import 'package:expense_tracking/widgets/pagination/paginated_list_view.dart';

class CategoryProvider extends ChangeNotifier {
  final CategoryRepository repository;

  late AsyncValue<List<Category>> categories;

  // Pagination state
  PaginationState<Category> paginationState =
      const PaginationState(pageSize: 20);
  List<Category> _allCategories = [];

  CategoryProvider({required this.repository}) {
    categories = AsyncValue.loading();
    fetchCategories();
  }

  Future<void> fetchCategories() async {
    categories = AsyncValue.loading();
    paginationState = paginationState.reset();
    notifyListeners();

    try {
      List<Category> data = await repository.getCategories();
      _allCategories = data;

      // Initialize pagination with first page
      _loadPage(0);

      categories = AsyncValue.success(data);
    } catch (e) {
      categories = AsyncValue.error(e);
      paginationState = paginationState.copyWith(error: e.toString());
    }

    notifyListeners();
  }

  void _loadPage(int page) {
    final startIndex = page * paginationState.pageSize;
    final endIndex =
        (startIndex + paginationState.pageSize).clamp(0, _allCategories.length);

    final pageItems = _allCategories.sublist(startIndex, endIndex);
    final hasMore = endIndex < _allCategories.length;

    paginationState = paginationState.copyWith(
      items: page == 0 ? pageItems : [...paginationState.items, ...pageItems],
      currentPage: page,
      hasMore: hasMore,
      isLoading: false,
    );
  }

  Future<void> loadMoreCategories() async {
    if (paginationState.isLoading || !paginationState.hasMore) return;

    paginationState = paginationState.copyWith(isLoading: true);
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 300));

    final nextPage = paginationState.currentPage + 1;
    _loadPage(nextPage);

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
