import 'package:expense_tracking/data/data/dummy_data/budget_dummy.dart';
import 'package:expense_tracking/data/repository/budget_repository.dart';
import 'package:expense_tracking/models/budget.dart';

class MockBudgetRepo implements BudgetRepository {
  List<Budget> budgets = dummyBudgets;

  @override
  Future<void> addBudget(Budget budget) async {
    budgets.add(budget);
  }

  @override
  Future<void> deleteBudget(int id) async {
    budgets.removeWhere((b) => b.id == id);
  }

  @override
  Future<List<Budget>> getBudgets() async {
    return budgets;
  }

  @override
  Future<void> updateBudget(Budget budget) async {
    final index = budgets.indexWhere((b) => b.id == budget.id);
    if (index != -1) {
      budgets[index] = budget;
    }
  }

  @override
  Future<List<Budget>> getBudgetsByCategory(int categoryId) async {
    return budgets.where((b) => b.categoryId == categoryId).toList();
  }

  @override
  Future<Budget?> getActiveBudgetForCategory(int categoryId) async {
    final now = DateTime.now();
    final activeBudgets = budgets
        .where((b) =>
            b.categoryId == categoryId &&
            b.isActive &&
            !b.fromDate.isAfter(now) &&
            !b.toDate.isBefore(now))
        .toList();

    return activeBudgets.isNotEmpty ? activeBudgets.first : null;
  }

  @override
  Future<List<Budget>> getActiveBudgets() async {
    final now = DateTime.now();
    return budgets
        .where((b) =>
            b.isActive && !b.fromDate.isAfter(now) && !b.toDate.isBefore(now))
        .toList();
  }
}
