import 'package:expense_tracking/models/category.dart';
import 'package:expense_tracking/models/filter_criteria.dart';
import 'package:expense_tracking/ui/provider/async_value.dart';
import 'package:expense_tracking/ui/provider/expense_provider.dart';
import 'package:expense_tracking/ui/provider/income_provider.dart';
import 'package:expense_tracking/ui/provider/category_provider.dart';
import 'package:expense_tracking/utils/category_helper.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  DateRange _selectedDateRange = DateRange.thisMonth;
  List<int> _selectedCategoryIds = [];

  @override
  Widget build(BuildContext context) {
    final expenseProvider = context.watch<ExpenseProvider>();
    final incomeProvider = context.watch<IncomeProvider>();
    final categoryProvider = context.watch<CategoryProvider>();

    final categories = categoryProvider.categories;

    // Check loading states
    if (categories.state == AsyncValueState.loading) {
      return const Scaffold(
        backgroundColor: Colors.white,
        body: Center(child: CircularProgressIndicator()),
      );
    }

    // Apply filters to get filtered data
    final filteredExpenses = _getFilteredExpenses(
      expenseProvider.expenses.data ?? [],
    );
    final filteredIncome = _getFilteredIncome(
      incomeProvider.incomes.data ?? [],
    );

    final totalExpense = filteredExpenses.fold<double>(
      0.0,
      (sum, e) => sum + e.amount,
    );
    final totalIncome = filteredIncome.fold<double>(
      0.0,
      (sum, i) => sum + i.amount,
    );
    final balance = totalIncome - totalExpense;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            "Analytics ",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text("📊", style: TextStyle(fontSize: 24)),
                        ],
                      ),
                      // Filter indicator
                      if (_selectedCategoryIds.isNotEmpty)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.purple[100],
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.filter_list,
                                size: 16,
                                color: Colors.purple[700],
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${_selectedCategoryIds.length}',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.purple[700],
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _getDateRangeLabel(_selectedDateRange),
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),

            // Quick Filter Controls
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Date Range Selector
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildDateChip('Today', DateRange.today),
                        _buildDateChip('Week', DateRange.last7Days),
                        _buildDateChip('Month', DateRange.thisMonth),
                        _buildDateChip('Year', DateRange.thisYear),
                        _buildDateChip('All', DateRange.all),
                      ],
                    ),
                  ),

                  // Category Filter
                  if (categories.data != null &&
                      categories.data!.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          // Clear all chip
                          if (_selectedCategoryIds.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ActionChip(
                                label: const Text('Clear'),
                                avatar: const Icon(Icons.clear, size: 18),
                                onPressed: () {
                                  setState(() {
                                    _selectedCategoryIds.clear();
                                  });
                                },
                              ),
                            ),
                          // Category chips
                          ...categories.data!.map((category) {
                            final isSelected =
                                _selectedCategoryIds.contains(category.id);
                            final color = category.color != null
                                ? CategoryHelper.intToColor(category.color)
                                : Colors.blue;
                            return Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: FilterChip(
                                label: Text(category.name),
                                selected: isSelected,
                                selectedColor: color?.withOpacity(0.3),
                                checkmarkColor: color,
                                onSelected: (selected) {
                                  setState(() {
                                    if (selected) {
                                      _selectedCategoryIds.add(category.id);
                                    } else {
                                      _selectedCategoryIds.remove(category.id);
                                    }
                                  });
                                },
                              ),
                            );
                          }).toList(),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),

                  // Insights Summary
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.blue[200]!),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.lightbulb_outline,
                            color: Colors.blue[700], size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _getInsightText(
                                filteredExpenses.length, totalExpense),
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.blue[900],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Summary Cards
                    Row(
                      children: [
                        Expanded(
                          child: _SummaryCard(
                            title: 'Total Income',
                            amount: totalIncome,
                            color: Colors.green,
                            icon: Icons.trending_up,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _SummaryCard(
                            title: 'Total Expense',
                            amount: totalExpense,
                            color: Colors.red,
                            icon: Icons.trending_down,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _SummaryCard(
                      title: 'Balance',
                      amount: balance,
                      color: balance >= 0 ? Colors.blue : Colors.orange,
                      icon: Icons.account_balance_wallet,
                      isWide: true,
                    ),
                    const SizedBox(height: 24),

                    // Expenses by Category Chart
                    if (categories.data != null && categories.data!.isNotEmpty)
                      _ExpensesByCategoryChart(
                        filteredExpenses: filteredExpenses,
                        categories: categories.data!,
                      ),
                    const SizedBox(height: 16),

                    // Info cards
                    _InfoCard(
                      title: 'Spending Trend',
                      subtitle: 'View your spending patterns over time',
                      icon: Icons.show_chart,
                      color: Colors.purple,
                    ),
                    const SizedBox(height: 12),
                    _InfoCard(
                      title: 'Category Breakdown',
                      subtitle: 'See where your money goes',
                      icon: Icons.donut_small,
                      color: Colors.orange,
                    ),
                    const SizedBox(height: 12),
                    _InfoCard(
                      title: 'Monthly Report',
                      subtitle: 'Compare your monthly expenses',
                      icon: Icons.calendar_month,
                      color: Colors.teal,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateChip(String label, DateRange range) {
    final isSelected = _selectedDateRange == range;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: isSelected,
        selectedColor: Colors.purple[100],
        checkmarkColor: Colors.purple[700],
        onSelected: (selected) {
          setState(() {
            _selectedDateRange = range;
          });
        },
      ),
    );
  }

  List<dynamic> _getFilteredExpenses(List expenses) {
    var filtered = expenses;

    // Apply date range filter
    final dateRange = _getDateTimeRange(_selectedDateRange);
    if (dateRange != null) {
      filtered = filtered.where((e) {
        final date = e.date ?? DateTime.now();
        return date.isAfter(dateRange.start) &&
            date.isBefore(dateRange.end.add(const Duration(days: 1)));
      }).toList();
    }

    // Apply category filter
    if (_selectedCategoryIds.isNotEmpty) {
      filtered = filtered
          .where((e) => _selectedCategoryIds.contains(e.categoryId))
          .toList();
    }

    return filtered;
  }

  List<dynamic> _getFilteredIncome(List income) {
    var filtered = income;

    // Apply date range filter
    final dateRange = _getDateTimeRange(_selectedDateRange);
    if (dateRange != null) {
      filtered = filtered.where((i) {
        final date = i.date ?? DateTime.now();
        return date.isAfter(dateRange.start) &&
            date.isBefore(dateRange.end.add(const Duration(days: 1)));
      }).toList();
    }

    return filtered;
  }

  DateTimeRange? _getDateTimeRange(DateRange range) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    switch (range) {
      case DateRange.today:
        return DateTimeRange(start: today, end: today);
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
      case DateRange.all:
        return null;
      case DateRange.custom:
        return null;
    }
  }

  String _getDateRangeLabel(DateRange range) {
    switch (range) {
      case DateRange.today:
        return 'Showing data for today';
      case DateRange.last7Days:
        return 'Showing last 7 days';
      case DateRange.last30Days:
        return 'Showing last 30 days';
      case DateRange.thisMonth:
        return 'Showing this month';
      case DateRange.lastMonth:
        return 'Showing last month';
      case DateRange.thisYear:
        return 'Showing this year';
      case DateRange.all:
        return 'Showing all time data';
      case DateRange.custom:
        return 'Custom date range';
    }
  }

  String _getInsightText(int expenseCount, double totalExpense) {
    if (expenseCount == 0) {
      return 'No expenses found for selected period';
    }
    final avgExpense = totalExpense / expenseCount;
    return '$expenseCount transactions • Avg: \$${avgExpense.toStringAsFixed(2)} per transaction';
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final double amount;
  final Color color;
  final IconData icon;
  final bool isWide;

  const _SummaryCard({
    required this.title,
    required this.amount,
    required this.color,
    required this.icon,
    this.isWide = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              if (isWide) const Spacer(),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '\$${amount.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: isWide ? 28 : 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;

  const _InfoCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[400]),
        ],
      ),
    );
  }
}

class _ExpensesByCategoryChart extends StatefulWidget {
  final List filteredExpenses;
  final List<Category> categories;

  const _ExpensesByCategoryChart({
    required this.filteredExpenses,
    required this.categories,
  });

  @override
  State<_ExpensesByCategoryChart> createState() =>
      _ExpensesByCategoryChartState();
}

class _ExpensesByCategoryChartState extends State<_ExpensesByCategoryChart> {
  int touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    // Compute category totals from filtered expenses
    final categoryTotals = <String, double>{};
    final categoryMap = {for (final c in widget.categories) c.id: c.name};

    for (final expense in widget.filteredExpenses) {
      final name = categoryMap[expense.categoryId] ?? 'Unknown';
      categoryTotals[name] = (categoryTotals[name] ?? 0.0) + expense.amount;
    }

    // Filter out zero values and sort by amount
    final sortedEntries = categoryTotals.entries
        .where((entry) => entry.value > 0)
        .toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    if (sortedEntries.isEmpty) {
      return Container(
        width: double.infinity,
        height: 250,
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.pie_chart, size: 64, color: Colors.grey[400]),
              const SizedBox(height: 12),
              Text(
                'No expense data',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      );
    }

    // Get category colors
    final categoryColors = <String, Color>{};
    for (var category in widget.categories) {
      final color = category.color != null
          ? CategoryHelper.intToColor(category.color)
          : _getDefaultColor(category.name);
      categoryColors[category.name] = color ?? Colors.blue;
    }

    final total = sortedEntries.fold<double>(0, (sum, e) => sum + e.value);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Expenses by Category',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              // Pie Chart
              Expanded(
                flex: 3,
                child: AspectRatio(
                  aspectRatio: 1,
                  child: PieChart(
                    PieChartData(
                      pieTouchData: PieTouchData(
                        touchCallback: (FlTouchEvent event, pieTouchResponse) {
                          setState(() {
                            if (!event.isInterestedForInteractions ||
                                pieTouchResponse == null ||
                                pieTouchResponse.touchedSection == null) {
                              touchedIndex = -1;
                              return;
                            }
                            touchedIndex = pieTouchResponse
                                .touchedSection!.touchedSectionIndex;
                          });
                        },
                      ),
                      borderData: FlBorderData(show: false),
                      sectionsSpace: 2,
                      centerSpaceRadius: 40,
                      sections: sortedEntries.asMap().entries.map((entry) {
                        final idx = entry.key;
                        final data = entry.value;
                        final isTouched = idx == touchedIndex;
                        final radius = isTouched ? 60.0 : 50.0;

                        final percentage = (data.value / total * 100);
                        final color = categoryColors[data.key] ?? Colors.grey;

                        return PieChartSectionData(
                          color: color,
                          value: data.value,
                          title: isTouched
                              ? '${percentage.toStringAsFixed(1)}%'
                              : '',
                          radius: radius,
                          titleStyle: TextStyle(
                            fontSize: 16.0,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            shadows: const [
                              Shadow(
                                color: Colors.black26,
                                blurRadius: 2,
                              )
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              // Legend
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: sortedEntries.take(5).map((entry) {
                    final color = categoryColors[entry.key] ?? Colors.grey;
                    final percentage = (entry.value / total * 100);
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: color,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  entry.key,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  '\$${entry.value.toStringAsFixed(0)} (${percentage.toStringAsFixed(1)}%)',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getDefaultColor(String categoryName) {
    switch (categoryName.toLowerCase()) {
      case 'supermarket':
      case 'groceries':
      case 'food':
        return Colors.orange;
      case 'rent':
      case 'mortgage':
        return Colors.brown;
      case 'utilities':
      case 'electricity':
        return Colors.yellow.shade700;
      case 'transportation':
      case 'transport':
        return Colors.green;
      case 'insurance':
        return Colors.red;
      case 'entertainment':
      case 'movie':
        return Colors.indigo;
      case 'shopping':
      case 'clothing':
        return Colors.cyan;
      default:
        return Colors.blue;
    }
  }
}
