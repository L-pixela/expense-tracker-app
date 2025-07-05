import 'package:expense_tracking/ui/provider/async_value.dart';
import 'package:expense_tracking/ui/provider/expense_provider.dart';
import 'package:flutter/material.dart';
import 'package:expense_tracking/widgets/card/summary_card.dart';
import 'package:provider/provider.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final total = context.watch<ExpenseProvider>().totalExpense;

    if (total.state == AsyncValueState.loading) {
      return const Center(child: CircularProgressIndicator());
    } else if (total.state == AsyncValueState.error) {
      return Center(child: Text('Error: ${total.error}'));
    } else {
      final List<SummaryCard> summaryCards = [
        SummaryCard(
          title: "Expense",
          content: "\$${total.data!.toStringAsFixed(2)}",
          status: Status.expense,
        ),
        const SummaryCard(
          title: "Income",
          content: "\$25.00",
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
              separatorBuilder: (context, index) => const SizedBox(width: 12),
            ),
          ),
        ],
      );
    }
  }
}
