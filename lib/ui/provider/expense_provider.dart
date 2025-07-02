import 'package:expense_tracking/data/repository/expense_repository.dart';
import 'package:expense_tracking/models/expense.dart';
import 'package:expense_tracking/ui/provider/async_value.dart';
import 'package:flutter/material.dart';

class ExpenseProvider extends ChangeNotifier {
  final ExpenseRepository repository;
  double _total = 0;

  late AsyncValue<List<Expense>> expenses;

  ExpenseProvider({required this.repository}) {
    expenses = AsyncValue.loading();
    fetchExpenses();
  }

  double get total => _total;

  Future<void> expenseSumByCategory(int id) async {
    final data = await repository.getExpenseByCategory(id);
    _total = data.fold(0, (sum, e) => sum + e.amount);
    notifyListeners();
  }

  Future<void> fetchExpenses() async {
    expenses = AsyncValue.loading();
    notifyListeners();

    try {
      List<Expense> data = await repository.getExpenses();

      expenses = AsyncValue.success(data);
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
