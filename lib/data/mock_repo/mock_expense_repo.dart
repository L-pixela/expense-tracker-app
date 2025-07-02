import 'package:expense_tracking/data/repository/expense_repository.dart';
import 'package:expense_tracking/models/expense.dart';

import 'package:expense_tracking/data/data/dummy_data/expense_dummy.dart';

class MockExpenseRepo implements ExpenseRepository {
  List<Expense> expenses = List.from(dummyExpenses);

  @override
  Future<List<Expense>> getExpenses() async {
    return expenses;
  }

  @override
  Future<void> addExpense(Expense expense) async {
    expenses.add(expense);
  }

  @override
  Future<void> deleteExpense(int id) async {
    expenses.removeWhere((e) => e.id == id);
  }

  @override
  Future<void> updateExpense(Expense expense) async {
    final index = expenses.indexWhere((e) => e.id == expense.id);
    if (index != -1) {
      expenses[index] = expense;
    }
  }

  @override
  Future<List<Expense>> getExpenseByCategory(int id) {
    // TODO: implement getExpenseByCategory
    throw UnimplementedError();
  }

  @override
  Future<double> getTotalByCategory(int categoryId) {
    // TODO: implement getTotalByCategory
    throw UnimplementedError();
  }
}
