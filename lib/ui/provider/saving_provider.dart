import 'package:expense_tracking/data/repository/saving_repository.dart';
import 'package:expense_tracking/models/saving.dart';
import 'package:expense_tracking/ui/provider/async_value.dart';
import 'package:flutter/material.dart';

enum GoalStatus {
  notStarted, // 0%
  inProgress, // 1-99%
  nearComplete, // 80-99%
  completed, // 100%
}

class SavingProvider extends ChangeNotifier {
  final SavingRepository repository;

  late AsyncValue<List<Saving>> savings;
  late AsyncValue<double> totalSaved;
  late AsyncValue<double> totalTarget;

  SavingProvider({required this.repository}) {
    savings = AsyncValue.loading();
    totalSaved = AsyncValue.loading();
    totalTarget = AsyncValue.loading();
    fetchSavings();
  }

  Future<void> fetchSavings() async {
    savings = AsyncValue.loading();
    totalSaved = AsyncValue.loading();
    totalTarget = AsyncValue.loading();
    notifyListeners();

    try {
      final data = await repository.getSavings();
      savings = AsyncValue.success(data);

      final saved = await repository.getTotalSaved();
      totalSaved = AsyncValue.success(saved);

      final target = await repository.getTotalTargetAmount();
      totalTarget = AsyncValue.success(target);
    } catch (e) {
      savings = AsyncValue.error(e);
      totalSaved = AsyncValue.error(e);
      totalTarget = AsyncValue.error(e);
    }

    notifyListeners();
  }

  Future<void> addSaving(Saving saving) async {
    try {
      await repository.addSaving(saving);
      await fetchSavings();
    } catch (e) {
      savings = AsyncValue.error(e);
      rethrow;
    }

    notifyListeners();
  }

  Future<void> updateSaving(Saving saving) async {
    try {
      await repository.updateSaving(saving);
      await fetchSavings();
    } catch (e) {
      savings = AsyncValue.error(e);
    }

    notifyListeners();
  }

  Future<void> deleteSaving(int id) async {
    try {
      await repository.deleteSaving(id);
      await fetchSavings();
    } catch (e) {
      savings = AsyncValue.error(e);
    }

    notifyListeners();
  }

  Future<Saving?> getSavingById(int id) async {
    try {
      return await repository.getSavingById(id);
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<List<Saving>> getActiveSavings() async {
    try {
      return await repository.getActiveSavings();
    } catch (e) {
      throw Exception(e);
    }
  }

  /// Add amount to saving goal
  Future<void> addToSaving(int id, double amount) async {
    try {
      final saving = await repository.getSavingById(id);
      if (saving != null) {
        final updated = saving.copyWith(
          savedAmount: saving.savedAmount + amount,
          updatedAt: DateTime.now(),
        );
        await repository.updateSaving(updated);
        await fetchSavings();
      }
    } catch (e) {
      savings = AsyncValue.error(e);
    }

    notifyListeners();
  }

  /// Withdraw amount from saving goal
  Future<void> withdrawFromSaving(int id, double amount) async {
    try {
      final saving = await repository.getSavingById(id);
      if (saving != null) {
        final newAmount =
            (saving.savedAmount - amount).clamp(0, double.infinity);
        final updated = saving.copyWith(
          savedAmount: newAmount as double,
          updatedAt: DateTime.now(),
        );
        await repository.updateSaving(updated);
        await fetchSavings();
      }
    } catch (e) {
      savings = AsyncValue.error(e);
    }

    notifyListeners();
  }

  /// Get goal status based on progress
  GoalStatus getGoalStatus(Saving saving) {
    final progress = saving.progressPercentage;

    if (progress >= 100) return GoalStatus.completed;
    if (progress >= 80) return GoalStatus.nearComplete;
    if (progress > 0) return GoalStatus.inProgress;
    return GoalStatus.notStarted;
  }

  /// Get color for goal status
  Color getStatusColor(GoalStatus status) {
    switch (status) {
      case GoalStatus.notStarted:
        return Colors.grey;
      case GoalStatus.inProgress:
        return Colors.blue;
      case GoalStatus.nearComplete:
        return Colors.orange;
      case GoalStatus.completed:
        return Colors.green;
    }
  }

  /// Get status label
  String getStatusLabel(GoalStatus status) {
    switch (status) {
      case GoalStatus.notStarted:
        return 'Not Started';
      case GoalStatus.inProgress:
        return 'In Progress';
      case GoalStatus.nearComplete:
        return 'Almost There';
      case GoalStatus.completed:
        return 'Completed';
    }
  }

  /// Calculate estimated completion date based on current pace
  DateTime? getEstimatedCompletionDate(Saving saving, {int daysHistory = 30}) {
    if (saving.isGoalReached) return DateTime.now();
    if (saving.savedAmount <= 0) return null;

    // Simple estimation: assume same pace continues
    final daysElapsed = DateTime.now().difference(saving.createdAt).inDays;
    if (daysElapsed <= 0) return null;

    final dailyRate = saving.savedAmount / daysElapsed;
    if (dailyRate <= 0) return null;

    final remainingAmount = saving.remainingAmount;
    final daysToComplete = (remainingAmount / dailyRate).ceil();

    return DateTime.now().add(Duration(days: daysToComplete));
  }

  /// Get overall savings summary
  Map<String, dynamic> getSavingsSummary(List<Saving> savingsList) {
    double totalTargetAmount = 0;
    double totalSavedAmount = 0;
    int completedCount = 0;
    int inProgressCount = 0;

    for (var saving in savingsList) {
      totalTargetAmount += saving.targetAmount;
      totalSavedAmount += saving.savedAmount;

      final status = getGoalStatus(saving);
      if (status == GoalStatus.completed) {
        completedCount++;
      } else if (status == GoalStatus.inProgress ||
          status == GoalStatus.nearComplete) {
        inProgressCount++;
      }
    }

    return {
      'totalTarget': totalTargetAmount,
      'totalSaved': totalSavedAmount,
      'totalRemaining': totalTargetAmount - totalSavedAmount,
      'overallPercentage': totalTargetAmount > 0
          ? (totalSavedAmount / totalTargetAmount * 100)
          : 0,
      'completedCount': completedCount,
      'inProgressCount': inProgressCount,
      'totalCount': savingsList.length,
    };
  }

  /// Check if milestone reached (25%, 50%, 75%, 100%)
  bool isMilestoneReached(Saving saving, int milestonePercentage) {
    return saving.progressPercentage >= milestonePercentage;
  }

  /// Get next milestone percentage
  int? getNextMilestone(Saving saving) {
    final progress = saving.progressPercentage;
    if (progress >= 100) return null;
    if (progress < 25) return 25;
    if (progress < 50) return 50;
    if (progress < 75) return 75;
    if (progress < 100) return 100;
    return null;
  }

  /// Calculate amount needed to reach next milestone
  double? getAmountToNextMilestone(Saving saving) {
    final nextMilestone = getNextMilestone(saving);
    if (nextMilestone == null) return null;

    final targetForMilestone = (saving.targetAmount * nextMilestone / 100);
    return targetForMilestone - saving.savedAmount;
  }
}
