import 'package:expense_tracking/models/saving.dart';

abstract class SavingRepository {
  Future<void> addSaving(Saving saving);
  Future<List<Saving>> getSavings();
  Future<void> updateSaving(Saving saving);
  Future<void> deleteSaving(int id);
  Future<Saving?> getSavingById(int id);
  Future<List<Saving>> getActiveSavings();
  Future<double> getTotalSaved();
  Future<double> getTotalTargetAmount();
}
