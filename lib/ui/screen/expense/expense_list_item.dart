import 'package:expense_tracking/utils/date_formatter.dart';
import 'package:flutter/material.dart';
import 'package:expense_tracking/models/expense.dart';
import 'package:expense_tracking/models/category.dart';
import 'package:expense_tracking/ui/provider/category_provider.dart';
import 'package:expense_tracking/utils/category_helper.dart';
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
  // Map category to icon and color (fallback for old categories)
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
        return Colors.orange;
      case 'rent':
      case 'mortgage':
        return Colors.brown;
      case 'utilities':
      case 'electricity':
      case 'electricity bill':
        return Colors.yellow.shade700;
      case 'transportation':
      case 'transport':
      case 'public transit pass':
        return Colors.green;
      case 'insurance':
      case 'health insurance premiums':
        return Colors.red;
      case 'entertainment':
      case 'movie':
      case 'movie tickets':
        return Colors.indigo;
      case 'shopping':
      case 'clothing':
      case 'everyday wear':
        return Colors.cyan;
      default:
        return Colors.blue;
    }
  }

  @override
  Widget build(BuildContext context) {
    final note = widget.expense.note ?? '';

    // Watch CategoryProvider to automatically update when categories change
    final categoryProvider = context.watch<CategoryProvider>();
    final category = categoryProvider.categories.data?.firstWhere(
      (cat) => cat.id == widget.expense.categoryId,
      orElse: () => Category(
        id: 0,
        name: '...',
        createdAt: DateTime.now(),
      ),
    );

    final categoryName = category?.name ?? '...';

    // Use category color/icon if available, otherwise fallback to hardcoded
    final categoryBaseColor = category?.color != null
        ? CategoryHelper.intToColor(category!.color)!
        : _getCategoryColor(categoryName);
    final categoryIcon = category?.icon != null
        ? CategoryHelper.stringToIcon(category!.icon)!
        : _getCategoryIcon(categoryName);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: widget.onEdit,
        onLongPress: widget.onDelete,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              // Category Icon
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: categoryBaseColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  categoryIcon,
                  color: categoryBaseColor,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              // Title and Category
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      note.isEmpty ? categoryName : note,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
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
              // Amount and Date
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '\$${widget.expense.amount.toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF9C7FFF),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    DateFormatter.formattedDate(widget.expense.date),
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
      ),
    );
  }
}
