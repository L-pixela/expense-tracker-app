import 'package:expense_tracking/models/category.dart';
import 'package:expense_tracking/models/filter_criteria.dart';
import 'package:expense_tracking/utils/category_helper.dart';
import 'package:flutter/material.dart';

/// Reusable filter bottom sheet for expenses, income, and analytics
class FilterBottomSheet extends StatefulWidget {
  final FilterCriteria initialFilter;
  final List<Category> categories;
  final Function(FilterCriteria) onApply;
  final bool showCategoryFilter;
  final bool showAmountFilter;
  final bool showDateFilter;
  final bool showSearchFilter;

  const FilterBottomSheet({
    super.key,
    required this.initialFilter,
    required this.categories,
    required this.onApply,
    this.showCategoryFilter = true,
    this.showAmountFilter = true,
    this.showDateFilter = true,
    this.showSearchFilter = true,
  });

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  late FilterCriteria _filter;
  late List<int> _selectedCategories;

  @override
  void initState() {
    super.initState();
    _filter = widget.initialFilter;
    _selectedCategories = widget.initialFilter.categoryIds ?? [];
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Filter Options',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    _filter = const FilterCriteria();
                    _selectedCategories = [];
                  });
                },
                child: const Text('Clear All'),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Date Range Filter
          if (widget.showDateFilter) ...[
            const Text(
              'Date Range',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: DateRange.values.map((range) {
                final isSelected = _filter.dateRange == range;
                return FilterChip(
                  label: Text(_getDateRangeLabel(range)),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      _filter = _filter.copyWith(
                        dateRange: selected ? range : DateRange.all,
                      );
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
          ],

          // Category Filter
          if (widget.showCategoryFilter && widget.categories.isNotEmpty) ...[
            const Text(
              'Categories',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: widget.categories.map((category) {
                final isSelected = _selectedCategories.contains(category.id);
                final color = category.color != null
                    ? CategoryHelper.intToColor(category.color)
                    : Colors.blue;
                return FilterChip(
                  label: Text(category.name),
                  selected: isSelected,
                  selectedColor: color?.withOpacity(0.3),
                  checkmarkColor: color,
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _selectedCategories.add(category.id);
                      } else {
                        _selectedCategories.remove(category.id);
                      }
                      _filter = _filter.copyWith(
                        categoryIds: _selectedCategories.isEmpty
                            ? null
                            : _selectedCategories,
                      );
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
          ],

          // Apply Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                widget.onApply(_filter);
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple[600],
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Apply Filters',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getDateRangeLabel(DateRange range) {
    switch (range) {
      case DateRange.today:
        return 'Today';
      case DateRange.last7Days:
        return 'Last 7 Days';
      case DateRange.last30Days:
        return 'Last 30 Days';
      case DateRange.thisMonth:
        return 'This Month';
      case DateRange.lastMonth:
        return 'Last Month';
      case DateRange.thisYear:
        return 'This Year';
      case DateRange.custom:
        return 'Custom';
      case DateRange.all:
        return 'All Time';
    }
  }
}
