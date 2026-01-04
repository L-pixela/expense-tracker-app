import 'package:expense_tracking/models/budget.dart';

abstract class BudgetRepository {
  Future<void> addBudget(Budget budget);
  Future<List<Budget>> getBudgets();
  Future<void> updateBudget(Budget budget);
  Future<void> deleteBudget(int id);
  Future<List<Budget>> getBudgetsByCategory(int categoryId);
  Future<Budget?> getActiveBudgetForCategory(int categoryId);
  Future<List<Budget>> getActiveBudgets();
}
