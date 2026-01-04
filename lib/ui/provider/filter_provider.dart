import 'package:expense_tracking/models/filter_criteria.dart';
import 'package:flutter/material.dart';

/// Provider to manage filter state across the app
class FilterProvider extends ChangeNotifier {
  FilterCriteria _expenseFilter = const FilterCriteria();
  FilterCriteria _incomeFilter = const FilterCriteria();
  FilterCriteria _analyticsFilter = const FilterCriteria();

  CustomDateRange? _customDateRange;

  // Getters
  FilterCriteria get expenseFilter => _expenseFilter;
  FilterCriteria get incomeFilter => _incomeFilter;
  FilterCriteria get analyticsFilter => _analyticsFilter;
  CustomDateRange? get customDateRange => _customDateRange;

  // Update expense filter
  void updateExpenseFilter(FilterCriteria filter) {
    _expenseFilter = filter;
    notifyListeners();
  }

  // Update income filter
  void updateIncomeFilter(FilterCriteria filter) {
    _incomeFilter = filter;
    notifyListeners();
  }

  // Update analytics filter
  void updateAnalyticsFilter(FilterCriteria filter) {
    _analyticsFilter = filter;
    notifyListeners();
  }

  // Set custom date range
  void setCustomDateRange(DateTime start, DateTime end) {
    _customDateRange = CustomDateRange(startDate: start, endDate: end);
    notifyListeners();
  }

  // Clear all filters
  void clearAllFilters() {
    _expenseFilter = const FilterCriteria();
    _incomeFilter = const FilterCriteria();
    _analyticsFilter = const FilterCriteria();
    _customDateRange = null;
    notifyListeners();
  }

  // Clear specific screen filter
  void clearExpenseFilter() {
    _expenseFilter = const FilterCriteria();
    notifyListeners();
  }

  void clearIncomeFilter() {
    _incomeFilter = const FilterCriteria();
    notifyListeners();
  }

  void clearAnalyticsFilter() {
    _analyticsFilter = const FilterCriteria();
    notifyListeners();
  }

  // Helper to get date range
  DateTimeRange? getDateRangeFromFilter(DateRange? dateRange) {
    if (dateRange == null || dateRange == DateRange.all) return null;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    switch (dateRange) {
      case DateRange.today:
        return DateTimeRange(
          start: today,
          end: today.add(const Duration(days: 1)),
        );
      case DateRange.last7Days:
        return DateTimeRange(
          start: today.subtract(const Duration(days: 7)),
          end: today,
        );
      case DateRange.last30Days:
        return DateTimeRange(
          start: today.subtract(const Duration(days: 30)),
          end: today,
        );
      case DateRange.thisMonth:
        return DateTimeRange(
          start: DateTime(now.year, now.month, 1),
          end: DateTime(now.year, now.month + 1, 0),
        );
      case DateRange.lastMonth:
        final lastMonth = DateTime(now.year, now.month - 1, 1);
        return DateTimeRange(
          start: lastMonth,
          end: DateTime(now.year, now.month, 0),
        );
      case DateRange.thisYear:
        return DateTimeRange(
          start: DateTime(now.year, 1, 1),
          end: DateTime(now.year, 12, 31),
        );
      case DateRange.custom:
        if (_customDateRange != null) {
          return DateTimeRange(
            start: _customDateRange!.startDate,
            end: _customDateRange!.endDate,
          );
        }
        return null;
      case DateRange.all:
        return null;
    }
  }
}
