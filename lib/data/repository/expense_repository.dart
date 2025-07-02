import 'package:expense_tracking/models/expense.dart';

abstract class ExpenseRepository {
  Future<void> addExpense(Expense expense);
  Future<List<Expense>> getExpenses();
  Future<void> updateExpense(Expense expense);
  Future<void> deleteExpense(int id);
  Future<List<Expense>> getExpenseByCategory(int id);
  Future<double> getTotalByCategory(int categoryId);
}
