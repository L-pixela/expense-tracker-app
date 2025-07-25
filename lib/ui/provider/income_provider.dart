import 'package:expense_tracking/data/repository/income_repository.dart';
import 'package:expense_tracking/models/income.dart';
import 'package:expense_tracking/ui/provider/async_value.dart';
import 'package:flutter/foundation.dart';

class IncomeProvider extends ChangeNotifier {
  final IncomeRepository repository;

  late AsyncValue<List<Income>> incomes;
  late AsyncValue<double> totalIncome;

  IncomeProvider({required this.repository}) {
    incomes = AsyncValue.loading();
    totalIncome = AsyncValue.loading();
    fetchIncomes();
  }

  Future<void> fetchIncomes() async {
    incomes = AsyncValue.loading();
    totalIncome = AsyncValue.loading();
    notifyListeners();

    try {
      List<Income> data = await repository.getIncomes();
      double total = 0;

      for (final i in data) {
        total += i.amount;
      }

      totalIncome = AsyncValue.success(total);
      incomes = AsyncValue.success(data);
    } catch (e) {
      incomes = AsyncValue.error(e);
    }

    notifyListeners();
  }

  Future<void> addIncome(Income income) async {
    try {
      await repository.addIncome(income);

      await fetchIncomes();
    } catch (e) {
      incomes = AsyncValue.error(e);
      rethrow;
    }

    notifyListeners();
  }

  Future<void> updateIncome(Income income) async {
    try {
      await repository.updateIncome(income);

      await fetchIncomes();
    } catch (e) {
      incomes = AsyncValue.error(e);
    }

    notifyListeners();
  }

  Future<void> deleteIncome(int id) async {
    try {
      await repository.deleteIncome(id);

      await fetchIncomes();
    } catch (e) {
      incomes = AsyncValue.error(e);
    }

    notifyListeners();
  }
}
