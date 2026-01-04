import 'package:expense_tracking/data/repository/expense_repository.dart';
import 'package:expense_tracking/models/category.dart';
import 'package:expense_tracking/models/expense.dart';
import 'package:expense_tracking/ui/provider/async_value.dart';
import 'package:expense_tracking/widgets/pagination/paginated_list_view.dart';
import 'package:flutter/material.dart';

class ExpenseProvider extends ChangeNotifier {
  final ExpenseRepository repository;

  late AsyncValue<List<Expense>> expenses;
  late AsyncValue<double> totalExpense;
  
  // Pagination state
  PaginationState<Expense> paginationState = const PaginationState(pageSize: 20);
  List<Expense> _allExpenses = [];

  ExpenseProvider({required this.repository}) {
    expenses = AsyncValue.loading();
    totalExpense = AsyncValue.loading();
    fetchExpenses();
  }

  Map<String, double> computeTotalByCategory(List<Category> categories) {
    final data = expenses.data ?? [];
    final categoryMap = {for (final c in categories) c.id: c.name};

    final totals = <String, double>{};

    for (final e in data) {
      final name = categoryMap[e.categoryId] ?? 'Unknown';
      totals[name] = ((totals[name] ?? 0.0) + e.amount);
    }

    return totals;
  }

  Future<void> fetchExpenses() async {
    expenses = AsyncValue.loading();
    totalExpense = AsyncValue.loading();
    paginationState = paginationState.reset();
    notifyListeners();

    try {
      List<Expense> data = await repository.getExpenses();
      _allExpenses = data;

      // Initialize pagination with first page
      _loadPage(0);

      double total = data.fold(0.0, (sum, e) => sum + e.amount);
      totalExpense = AsyncValue.success(total);
      
      expenses = AsyncValue.success(data);
    } catch (e) {
      expenses = AsyncValue.error(e);
      paginationState = paginationState.copyWith(error: e.toString());
    }

    notifyListeners();
  }

  void _loadPage(int page) {
    final startIndex = page * paginationState.pageSize;
    final endIndex = (startIndex + paginationState.pageSize).clamp(0, _allExpenses.length);
    
    final pageItems = _allExpenses.sublist(startIndex, endIndex);
    final hasMore = endIndex < _allExpenses.length;
    
    paginationState = paginationState.copyWith(
      items: page == 0 ? pageItems : [...paginationState.items, ...pageItems],
      currentPage: page,
      hasMore: hasMore,
      isLoading: false,
    );
  }

  Future<void> loadMoreExpenses() async {
    if (paginationState.isLoading || !paginationState.hasMore) return;

    paginationState = paginationState.copyWith(isLoading: true);
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 300)); // Simulate network delay
    
    final nextPage = paginationState.currentPage + 1;
    _loadPage(nextPage);
    
    notifyListeners();
  }

  Future<void> addExpense(Expense expense) async {
    try {
      await repository.addExpense(expense);

      await fetchExpenses();
    } catch (e) {
      expenses = AsyncValue.error(e);
      rethrow;
    }

    notifyListeners();
  }

  Future<void> deleteExpense(int id) async {
    try {
      await repository.deleteExpense(id);

      await fetchExpenses();
    } catch (e) {
      expenses = AsyncValue.error(e);
    }

    notifyListeners();
  }

  Future<void> updateExpense(Expense expense) async {
    try {
      await repository.updateExpense(expense);

      await fetchExpenses();
    } catch (e) {
      expenses = AsyncValue.error(e);
    }

    notifyListeners();
  }
}
