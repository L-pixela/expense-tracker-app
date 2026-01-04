import 'package:expense_tracking/data/repository/budget_repository.dart';
import 'package:expense_tracking/models/budget.dart';
import 'package:expense_tracking/models/expense.dart';
import 'package:expense_tracking/ui/provider/async_value.dart';
import 'package:flutter/material.dart';

enum BudgetStatus {
  good, // < 50%
  moderate, // 50-75%
  warning, // 75-90%
  critical, // 90-100%
  exceeded, // > 100%
}

class BudgetProvider extends ChangeNotifier {
  final BudgetRepository repository;

  late AsyncValue<List<Budget>> budgets;
  late AsyncValue<List<Budget>> activeBudgets;

  BudgetProvider({required this.repository}) {
    budgets = AsyncValue.loading();
    activeBudgets = AsyncValue.loading();
    fetchBudgets();
    fetchActiveBudgets();
  }

  Future<void> fetchBudgets() async {
    budgets = AsyncValue.loading();
    notifyListeners();

    try {
      final data = await repository.getBudgets();
      budgets = AsyncValue.success(data);
    } catch (e) {
      budgets = AsyncValue.error(e);
    }

    notifyListeners();
  }

  Future<void> fetchActiveBudgets() async {
    activeBudgets = AsyncValue.loading();
    notifyListeners();

    try {
      final data = await repository.getActiveBudgets();
      activeBudgets = AsyncValue.success(data);
    } catch (e) {
      activeBudgets = AsyncValue.error(e);
    }

    notifyListeners();
  }

  Future<void> addBudget(Budget budget) async {
    try {
      await repository.addBudget(budget);
      await fetchBudgets();
      await fetchActiveBudgets();
    } catch (e) {
      budgets = AsyncValue.error(e);
      rethrow;
    }

    notifyListeners();
  }

  Future<void> updateBudget(Budget budget) async {
    try {
      await repository.updateBudget(budget);
      await fetchBudgets();
      await fetchActiveBudgets();
    } catch (e) {
      budgets = AsyncValue.error(e);
    }

    notifyListeners();
  }

  Future<void> deleteBudget(int id) async {
    try {
      await repository.deleteBudget(id);
      await fetchBudgets();
      await fetchActiveBudgets();
    } catch (e) {
      budgets = AsyncValue.error(e);
    }

    notifyListeners();
  }

  Future<List<Budget>> getBudgetsByCategory(int categoryId) async {
    try {
      return await repository.getBudgetsByCategory(categoryId);
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<Budget?> getActiveBudgetForCategory(int categoryId) async {
    try {
      return await repository.getActiveBudgetForCategory(categoryId);
    } catch (e) {
      throw Exception(e);
    }
  }

  /// Calculate total spent for a budget from expenses
  double calculateSpent(Budget budget, List<Expense> expenses) {
    final categoryExpenses = expenses.where((e) =>
        e.categoryId == budget.categoryId &&
        e.date != null &&
        e.date!.isAfter(budget.fromDate) &&
        e.date!.isBefore(budget.toDate.add(const Duration(days: 1))));

    return categoryExpenses.fold(0.0, (sum, e) => sum + e.amount);
  }

  /// Calculate remaining amount in budget
  double calculateRemaining(Budget budget, List<Expense> expenses) {
    final spent = calculateSpent(budget, expenses);
    return budget.amount - spent;
  }

  /// Calculate budget usage percentage
  double calculatePercentage(Budget budget, List<Expense> expenses) {
    if (budget.amount <= 0) return 0;
    final spent = calculateSpent(budget, expenses);
    return (spent / budget.amount * 100).clamp(0, 200);
  }

  /// Get budget status based on usage percentage
  BudgetStatus getBudgetStatus(Budget budget, List<Expense> expenses) {
    final percentage = calculatePercentage(budget, expenses);

    if (percentage > 100) return BudgetStatus.exceeded;
    if (percentage >= 90) return BudgetStatus.critical;
    if (percentage >= 75) return BudgetStatus.warning;
    if (percentage >= 50) return BudgetStatus.moderate;
    return BudgetStatus.good;
  }

  /// Get color for budget status
  Color getStatusColor(BudgetStatus status) {
    switch (status) {
      case BudgetStatus.good:
        return Colors.green;
      case BudgetStatus.moderate:
        return Colors.blue;
      case BudgetStatus.warning:
        return Colors.orange;
      case BudgetStatus.critical:
        return Colors.deepOrange;
      case BudgetStatus.exceeded:
        return Colors.red;
    }
  }

  /// Get status label
  String getStatusLabel(BudgetStatus status) {
    switch (status) {
      case BudgetStatus.good:
        return 'On Track';
      case BudgetStatus.moderate:
        return 'Good';
      case BudgetStatus.warning:
        return 'High';
      case BudgetStatus.critical:
        return 'Critical';
      case BudgetStatus.exceeded:
        return 'Exceeded';
    }
  }

  /// Calculate days remaining in budget period
  int getDaysRemaining(Budget budget) {
    final now = DateTime.now();
    if (now.isAfter(budget.toDate)) return 0;
    return budget.toDate.difference(now).inDays + 1;
  }

  /// Check if budget should trigger alert
  bool shouldAlert(
      Budget budget, List<Expense> expenses, int thresholdPercentage) {
    final percentage = calculatePercentage(budget, expenses);
    return percentage >= thresholdPercentage;
  }

  /// Get overall budget summary
  Map<String, dynamic> getBudgetSummary(
      List<Budget> budgets, List<Expense> expenses) {
    double totalBudget = 0;
    double totalSpent = 0;
    int exceededCount = 0;
    int onTrackCount = 0;

    for (var budget in budgets) {
      totalBudget += budget.amount;
      final spent = calculateSpent(budget, expenses);
      totalSpent += spent;

      final status = getBudgetStatus(budget, expenses);
      if (status == BudgetStatus.exceeded) {
        exceededCount++;
      } else if (status == BudgetStatus.good) {
        onTrackCount++;
      }
    }

    return {
      'totalBudget': totalBudget,
      'totalSpent': totalSpent,
      'remaining': totalBudget - totalSpent,
      'percentage': totalBudget > 0 ? (totalSpent / totalBudget * 100) : 0,
      'exceededCount': exceededCount,
      'onTrackCount': onTrackCount,
      'totalCount': budgets.length,
    };
  }
}
