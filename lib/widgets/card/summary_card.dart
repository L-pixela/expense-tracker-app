import 'package:flutter/material.dart';

enum Status {
  income("Income", Colors.green),
  expense("Expense", Colors.red),
  saving("Saving", Colors.amber);

  final String label;
  final Color color;

  const Status(
    this.label,
    this.color,
  );

  @override
  String toString() => label;
}

class SummaryCard extends StatelessWidget {
  final String title;
  final String content;
  final Status status;
  const SummaryCard({
    super.key,
    required this.title,
    required this.content,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(content, style: TextStyle(fontSize: 24, color: status.color)),
          ],
        ),
      ),
    );
  }
}
