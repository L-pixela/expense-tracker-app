import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:expense_tracking/models/income.dart';

class IncomeListTile extends StatefulWidget {
  final Income income;
  final void Function()? onEdit;
  final void Function()? onDelete;

  const IncomeListTile({
    super.key,
    required this.income,
    this.onEdit,
    this.onDelete,
  });

  @override
  State<IncomeListTile> createState() => _IncomeListTileState();
}

class _IncomeListTileState extends State<IncomeListTile> {
  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat.yMMMMd().format(widget.income.date);
    final formattedAmount =
        NumberFormat.currency(symbol: "\$").format(widget.income.amount);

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
          child: Icon(Icons.trending_up,
              color: Colors.white), // Changed icon for income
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
            if (widget.income.note != null && widget.income.note!.isNotEmpty)
              Text(widget.income.note!),
            Text(
              formattedDate,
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
