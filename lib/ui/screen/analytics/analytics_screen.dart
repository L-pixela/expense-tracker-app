import 'package:expense_tracking/models/category.dart';
import 'package:expense_tracking/ui/provider/async_value.dart';
import 'package:expense_tracking/ui/provider/expense_provider.dart';
import 'package:expense_tracking/ui/provider/income_provider.dart';
import 'package:expense_tracking/ui/provider/category_provider.dart';
import 'package:expense_tracking/utils/category_helper.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final expenseProvider = context.watch<ExpenseProvider>();
    final incomeProvider = context.watch<IncomeProvider>();
    final categoryProvider = context.watch<CategoryProvider>();

    final totalExpenseAsync = expenseProvider.totalExpense;
    final totalIncomeAsync = incomeProvider.totalIncome;
    final categories = categoryProvider.categories;

    // Check loading states
    if (totalExpenseAsync.state == AsyncValueState.loading ||
        totalIncomeAsync.state == AsyncValueState.loading) {
      return const Scaffold(
        backgroundColor: Colors.white,
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final totalExpense = totalExpenseAsync.data ?? 0.0;
    final totalIncome = totalIncomeAsync.data ?? 0.0;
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
                  const SizedBox(height: 4),
                  Text(
                    "Track your financial insights",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),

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
                    if (categories.state == AsyncValueState.success &&
                        categories.data!.isNotEmpty)
                      _ExpensesByCategoryChart(
                        expenseProvider: expenseProvider,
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
  final ExpenseProvider expenseProvider;
  final List<Category> categories;

  const _ExpensesByCategoryChart({
    required this.expenseProvider,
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
    final categoryTotals =
        widget.expenseProvider.computeTotalByCategory(widget.categories);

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
