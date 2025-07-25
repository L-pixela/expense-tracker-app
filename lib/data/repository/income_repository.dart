import 'package:expense_tracking/models/income.dart';

abstract class IncomeRepository {
  Future<void> addIncome(Income income);
  Future<List<Income>> getIncomes();
  Future<void> updateIncome(Income income);
  Future<void> deleteIncome(int id);
}
