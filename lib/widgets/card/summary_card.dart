import 'package:expense_tracking/ui/theme/app_theme.dart';
import 'package:flutter/material.dart';

enum Status {
  income("Income", Colors.green),
  expense("Expense", Colors.red),
  saving("Saving", Colors.amber);

  final String label;
  final Color color;

  const Status(this.label, this.color);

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
    final appTheme = AppTheme();

    return Card(
      elevation: appTheme.elevationHigh,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(appTheme.borderRadius),
      ),
      color: appTheme.surfaceColor,
      child: Padding(
        padding: EdgeInsets.all(appTheme.spacingM),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: appTheme.fontSizeM,
                fontWeight: appTheme.fontWeightBold,
                color: appTheme.textPrimary,
              ),
            ),
            SizedBox(height: appTheme.spacingS),
            Text(
              content,
              style: TextStyle(
                fontSize: appTheme.fontSizeXL,
                fontWeight: appTheme.fontWeightBold,
                color: status.color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
