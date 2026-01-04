import 'package:expense_tracking/data/data/dummy_data/saving_dummy.dart';
import 'package:expense_tracking/data/repository/saving_repository.dart';
import 'package:expense_tracking/models/saving.dart';

class MockSavingRepo implements SavingRepository {
  List<Saving> savings = dummySavings;

  @override
  Future<void> addSaving(Saving saving) async {
    savings.add(saving);
  }

  @override
  Future<void> deleteSaving(int id) async {
    savings.removeWhere((s) => s.id == id);
  }

  @override
  Future<List<Saving>> getSavings() async {
    return savings;
  }

  @override
  Future<void> updateSaving(Saving saving) async {
    final index = savings.indexWhere((s) => s.id == saving.id);
    if (index != -1) {
      savings[index] = saving;
    }
  }

  @override
  Future<Saving?> getSavingById(int id) async {
    try {
      return savings.firstWhere((s) => s.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<Saving>> getActiveSavings() async {
    return savings.where((s) => !s.isCompleted).toList();
  }

  @override
  Future<double> getTotalSaved() async {
    return savings.fold<double>(0.0, (sum, s) => sum + s.savedAmount);
  }

  @override
  Future<double> getTotalTargetAmount() async {
    return savings.fold<double>(0.0, (sum, s) => sum + s.targetAmount);
  }
}
