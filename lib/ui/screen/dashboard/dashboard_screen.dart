import 'package:expense_tracking/ui/provider/async_value.dart';
import 'package:expense_tracking/ui/provider/category_provider.dart';
import 'package:expense_tracking/ui/provider/expense_provider.dart';
import 'package:expense_tracking/ui/provider/income_provider.dart';
import 'package:expense_tracking/ui/screen/dashboard/category_summary_chart/category_summary_pie_chart.dart';
import 'package:expense_tracking/ui/theme/app_theme.dart';
import 'package:expense_tracking/widgets/appbar/screen_header.dart';
import 'package:flutter/material.dart';
import 'package:expense_tracking/widgets/card/summary_card.dart';
import 'package:provider/provider.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appTheme = AppTheme();

    final expenseProvider = context.watch<ExpenseProvider>();
    final categoryProvider = context.watch<CategoryProvider>();
    final incomeProvider = context.watch<IncomeProvider>();

    final expenseState = expenseProvider.expenses.state;
    final categoryState = categoryProvider.categories.state;

    if (expenseState == AsyncValueState.loading ||
        categoryState == AsyncValueState.loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (expenseState == AsyncValueState.error ||
        categoryState == AsyncValueState.error) {
      return Center(
        child: Text(
          'Failed to load data.\nExpense error: ${expenseProvider.expenses.error}\nCategory error: ${categoryProvider.categories.error}',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: appTheme.fontSizeM,
            color: appTheme.textPrimary,
          ),
        ),
      );
    }

    final total = expenseProvider.totalExpense;
    final totalsByCategory = expenseProvider
        .computeTotalByCategory(categoryProvider.categories.data!);

    final totals = totalsByCategory.values.fold(0.0, (a, b) => a + b);

    final sortedEntries = totalsByCategory.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    if (total.state == AsyncValueState.loading) {
      return const Center(child: CircularProgressIndicator());
    } else if (total.state == AsyncValueState.error) {
      return Center(
          child: Text(
        'Error: ${total.error}',
        style: TextStyle(color: appTheme.textPrimary),
      ));
    } else {
      final List<SummaryCard> summaryCards = [
        SummaryCard(
          title: "Expense",
          content: "\$${total.data!.toStringAsFixed(2)}",
          status: Status.expense,
        ),
        SummaryCard(
          title: "Income",
          content:
              "\$${incomeProvider.totalIncome.data?.toStringAsFixed(2) ?? '0.00'}",
          status: Status.income,
        ),
        const SummaryCard(
          title: "Saving",
          content: "\$100.00",
          status: Status.saving,
        ),
      ];

      return Column(
        children: [
          // Header Section
          ScreenHeader(
            title: "Dashboard",
            // emoji: "👋",
            subtitle: "Check your reports and statistics",
          ),

          // Scrollable Content
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 8),

                  // Summary Cards Section
                  SizedBox(
                    height: 150,
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      scrollDirection: Axis.horizontal,
                      itemCount: summaryCards.length,
                      itemBuilder: (context, index) => SizedBox(
                        width: 140,
                        child: summaryCards[index],
                      ),
                      separatorBuilder: (context, index) =>
                          const SizedBox(width: 12),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Pie Chart Section
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Card(
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text("Spending by Category",
                                style: TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 20),
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 300),
                              child: CategoryPieChart(
                                  key: ValueKey(totalsByCategory.entries
                                      .map((e) => e.key + e.value.toString())
                                      .join()),
                                  data: totalsByCategory),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Category Breakdown Section
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Card(
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.all(16),
                            child: Text(
                              "Category Breakdown",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: sortedEntries.length,
                            itemBuilder: (context, index) {
                              final entry = sortedEntries[index];
                              final name = entry.key;
                              final amount = entry.value;
                              final percentage =
                                  totals > 0 ? (amount / totals) * 100 : 0;

                              return ListTile(
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 4),
                                leading: CircleAvatar(
                                  backgroundColor: Colors.primaries[
                                      index % Colors.primaries.length],
                                  radius: 16,
                                  child: Text(
                                    '${index + 1}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                title: Text(
                                  name,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15),
                                ),
                                subtitle: Text(
                                  "${percentage.toStringAsFixed(1)}% of total",
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 13,
                                  ),
                                ),
                                trailing: Text(
                                  "\$${amount.toStringAsFixed(2)}",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                  ),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 8),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24), // Bottom padding
                ],
              ),
            ),
          ),
        ],
      );
    }
  }
}
