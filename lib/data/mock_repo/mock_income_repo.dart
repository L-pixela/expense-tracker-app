import 'package:expense_tracking/data/data/dummy_data/income_dummy.dart';
import 'package:expense_tracking/data/repository/income_repository.dart';
import 'package:expense_tracking/models/income.dart';

class MockIncomeRepo implements IncomeRepository {
  List<Income> incomes = dummyIncomes;

  @override
  Future<void> addIncome(Income income) async {
    incomes.add(income);
  }

  @override
  Future<void> deleteIncome(int id) async {
    incomes.removeWhere((i) => i.id == id);
  }

  @override
  Future<List<Income>> getIncomes() async {
    return incomes;
  }

  @override
  Future<void> updateIncome(Income income) async {
    final index = incomes.indexWhere((i) => i.id == income.id);
    if (index != -1) {
      incomes[index] = income;
    }
  }
}
