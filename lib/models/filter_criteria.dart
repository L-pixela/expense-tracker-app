/// Filter criteria model for filtering expenses, income, and analytics data
class FilterCriteria {
  final DateRange? dateRange;
  final List<int>? categoryIds;
  final double? minAmount;
  final double? maxAmount;
  final String? searchQuery;
  final SortOption sortOption;
  final SortOrder sortOrder;

  const FilterCriteria({
    this.dateRange,
    this.categoryIds,
    this.minAmount,
    this.maxAmount,
    this.searchQuery,
    this.sortOption = SortOption.date,
    this.sortOrder = SortOrder.descending,
  });

  FilterCriteria copyWith({
    DateRange? dateRange,
    List<int>? categoryIds,
    double? minAmount,
    double? maxAmount,
    String? searchQuery,
    SortOption? sortOption,
    SortOrder? sortOrder,
  }) {
    return FilterCriteria(
      dateRange: dateRange ?? this.dateRange,
      categoryIds: categoryIds ?? this.categoryIds,
      minAmount: minAmount ?? this.minAmount,
      maxAmount: maxAmount ?? this.maxAmount,
      searchQuery: searchQuery ?? this.searchQuery,
      sortOption: sortOption ?? this.sortOption,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  FilterCriteria clear() {
    return const FilterCriteria();
  }

  bool get hasActiveFilters {
    return dateRange != null ||
        (categoryIds != null && categoryIds!.isNotEmpty) ||
        minAmount != null ||
        maxAmount != null ||
        (searchQuery != null && searchQuery!.isNotEmpty);
  }

  int get activeFilterCount {
    int count = 0;
    if (dateRange != null) count++;
    if (categoryIds != null && categoryIds!.isNotEmpty) count++;
    if (minAmount != null || maxAmount != null) count++;
    if (searchQuery != null && searchQuery!.isNotEmpty) count++;
    return count;
  }
}

enum DateRange {
  today,
  last7Days,
  last30Days,
  thisMonth,
  lastMonth,
  thisYear,
  custom,
  all,
}

enum SortOption {
  date,
  amount,
  category,
  name,
}

enum SortOrder {
  ascending,
  descending,
}

class CustomDateRange {
  final DateTime startDate;
  final DateTime endDate;

  const CustomDateRange({
    required this.startDate,
    required this.endDate,
  });
}
