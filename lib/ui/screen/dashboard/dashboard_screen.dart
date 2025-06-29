import 'package:flutter/material.dart';
import 'package:expense_tracking/widgets/card/summary_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static List<SummaryCard> summaryCards = [
    const SummaryCard(
      title: "Expense",
      content: "\$25.00",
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

  @override
  Widget build(BuildContext context) {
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
