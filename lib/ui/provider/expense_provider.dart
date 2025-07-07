import 'package:expense_tracking/data/repository/expense_repository.dart';
import 'package:expense_tracking/models/category.dart';
import 'package:expense_tracking/models/expense.dart';
import 'package:expense_tracking/ui/provider/async_value.dart';
import 'package:flutter/material.dart';

class ExpenseProvider extends ChangeNotifier {
  final ExpenseRepository repository;

  late AsyncValue<List<Expense>> expenses;
  late AsyncValue<double> totalExpense;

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
    notifyListeners();

    try {
      List<Expense> data = await repository.getExpenses();

      expenses = AsyncValue.success(data);

      double total = data.fold(0.0, (sum, e) => sum + e.amount);

      totalExpense = AsyncValue.success(total);
    } catch (e) {
      expenses = AsyncValue.error(e);
    }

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
