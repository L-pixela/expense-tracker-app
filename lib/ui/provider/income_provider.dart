import 'package:expense_tracking/data/repository/income_repository.dart';
import 'package:expense_tracking/models/income.dart';
import 'package:expense_tracking/ui/provider/async_value.dart';
import 'package:expense_tracking/widgets/pagination/paginated_list_view.dart';
import 'package:flutter/foundation.dart';

class IncomeProvider extends ChangeNotifier {
  final IncomeRepository repository;

  late AsyncValue<List<Income>> incomes;
  late AsyncValue<double> totalIncome;

  // Pagination state
  PaginationState<Income> paginationState = const PaginationState(pageSize: 20);
  List<Income> _allIncomes = [];

  IncomeProvider({required this.repository}) {
    incomes = AsyncValue.loading();
    totalIncome = AsyncValue.loading();
    fetchIncomes();
  }

  Future<void> fetchIncomes() async {
    incomes = AsyncValue.loading();
    totalIncome = AsyncValue.loading();
    paginationState = paginationState.reset();
    notifyListeners();

    try {
      List<Income> data = await repository.getIncomes();
      _allIncomes = data;

      // Initialize pagination with first page
      _loadPage(0);

      double total = data.fold(0.0, (sum, i) => sum + i.amount);
      totalIncome = AsyncValue.success(total);
      incomes = AsyncValue.success(data);
    } catch (e) {
      incomes = AsyncValue.error(e);
      paginationState = paginationState.copyWith(error: e.toString());
    }

    notifyListeners();
  }

  void _loadPage(int page) {
    final startIndex = page * paginationState.pageSize;
    final endIndex =
        (startIndex + paginationState.pageSize).clamp(0, _allIncomes.length);

    final pageItems = _allIncomes.sublist(startIndex, endIndex);
    final hasMore = endIndex < _allIncomes.length;

    paginationState = paginationState.copyWith(
      items: page == 0 ? pageItems : [...paginationState.items, ...pageItems],
      currentPage: page,
      hasMore: hasMore,
      isLoading: false,
    );
  }

  Future<void> loadMoreIncomes() async {
    if (paginationState.isLoading || !paginationState.hasMore) return;

    paginationState = paginationState.copyWith(isLoading: true);
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 300));

    final nextPage = paginationState.currentPage + 1;
    _loadPage(nextPage);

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
