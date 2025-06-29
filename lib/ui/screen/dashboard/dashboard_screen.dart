import 'package:expense_tracking/ui/screen/category/category_screen.dart';
import 'package:flutter/material.dart';
import 'package:expense_tracking/widgets/card/summary_card.dart';

class DashboardScreen extends StatelessWidget {
  DashboardScreen({super.key});

  final List<SummaryCard> summaryCards = [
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
        SizedBox(
          child: ElevatedButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => CategoryScreen()));
              },
              child: Text("Category Cookie")),
        )
      ],
    );
  }
}
