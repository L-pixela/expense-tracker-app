import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:expense_tracking/models/expense.dart';
import 'package:expense_tracking/ui/provider/category_provider.dart';
import 'package:provider/provider.dart';

class ExpenseListTile extends StatefulWidget {
  final Expense expense;
  final void Function()? onEdit;
  final void Function()? onDelete;

  const ExpenseListTile({
    super.key,
    required this.expense,
    this.onEdit,
    this.onDelete,
  });

  @override
  State<ExpenseListTile> createState() => _ExpenseListTileState();
}

class _ExpenseListTileState extends State<ExpenseListTile> {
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

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat.yMMMMd().format(widget.expense.date);
    final formattedAmount =
        NumberFormat.currency(symbol: "\$").format(widget.expense.amount);

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        leading: const CircleAvatar(
          backgroundColor: Colors.green,
          child: Icon(Icons.attach_money, color: Colors.white),
        ),
        title: Text(
          formattedAmount,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.expense.note != null && widget.expense.note!.isNotEmpty)
              Text(widget.expense.note!),
            Text(
              "$categoryName • $formattedDate",
              style: TextStyle(color: Colors.grey[700]),
            ),
          ],
        ),
        trailing: PopupMenuButton<String>(
          icon: const Icon(Icons.more_vert),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          onSelected: (value) {
            if (value == 'edit') {
              widget.onEdit?.call();
            } else if (value == 'delete') {
              widget.onDelete?.call();
            }
          },
          itemBuilder: (context) => const [
            PopupMenuItem(value: 'edit', child: Text('Edit')),
            PopupMenuItem(value: 'delete', child: Text('Delete')),
          ],
        ),
      ),
    );
  }
}
