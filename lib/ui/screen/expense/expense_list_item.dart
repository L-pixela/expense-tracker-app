import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:expense_tracking/models/expense.dart';
import 'package:expense_tracking/ui/provider/category_provider.dart';
import 'package:provider/provider.dart';

class ExpenseListItem extends StatefulWidget {
  final Expense expense;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const ExpenseListItem({
    super.key,
    required this.expense,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  State<ExpenseListItem> createState() => _ExpenseListItemState();
}

class _ExpenseListItemState extends State<ExpenseListItem> {
  String categoryName = '...';

  @override
  void initState() {
    super.initState();
    _loadCategory();
  }

  Future<void> _loadCategory() async {
    final category = await context
        .read<CategoryProvider>()
        .getCategoryById(widget.expense.categoryId);

    setState(() {
      categoryName = category.name;
    });
  }

  // Map category to icon and color
  IconData _getCategoryIcon(String? category) {
    switch (category?.toLowerCase()) {
      case 'supermarket':
      case 'groceries':
      case 'food':
        return Icons.shopping_cart;
      case 'rent':
      case 'mortgage':
        return Icons.home;
      case 'utilities':
      case 'electricity':
      case 'electricity bill':
        return Icons.bolt;
      case 'transportation':
      case 'transport':
      case 'public transit pass':
        return Icons.directions_bus;
      case 'insurance':
      case 'health insurance premiums':
        return Icons.shield;
      case 'entertainment':
      case 'movie':
      case 'movie tickets':
        return Icons.movie;
      case 'shopping':
      case 'clothing':
      case 'everyday wear':
        return Icons.shopping_bag;
      default:
        return Icons.receipt;
    }
  }

  Color _getCategoryColor(String? category) {
    switch (category?.toLowerCase()) {
      case 'supermarket':
      case 'groceries':
      case 'food':
        return Colors.orange.shade100;
      case 'rent':
      case 'mortgage':
        return Colors.brown.shade100;
      case 'utilities':
      case 'electricity':
      case 'electricity bill':
        return Colors.yellow.shade100;
      case 'transportation':
      case 'transport':
      case 'public transit pass':
        return Colors.green.shade100;
      case 'insurance':
      case 'health insurance premiums':
        return Colors.red.shade100;
      case 'entertainment':
      case 'movie':
      case 'movie tickets':
        return Colors.grey.shade800;
      case 'shopping':
      case 'clothing':
      case 'everyday wear':
        return Colors.cyan.shade100;
      default:
        return Colors.grey.shade200;
    }
  }

  String _formatDate(DateTime date) {
    return DateFormat('d MMMM yyyy').format(date);
  }

  @override
  Widget build(BuildContext context) {
    final note = widget.expense.note ?? '';
    final formattedAmount =
        NumberFormat.currency(symbol: "\$", decimalDigits: 0)
            .format(widget.expense.amount);

    return GestureDetector(
      onTap: widget.onEdit,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade200,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Icon container
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: _getCategoryColor(categoryName),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                _getCategoryIcon(categoryName),
                color: Colors.grey.shade700,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            // Title and subtitle
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    note.isEmpty ? categoryName : note,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    categoryName,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
            // Amount and date
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  formattedAmount,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.deepPurple.shade400,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _formatDate(widget.expense.date),
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
