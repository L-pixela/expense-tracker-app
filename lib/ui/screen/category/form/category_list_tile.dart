import 'package:flutter/material.dart';
import 'package:expense_tracking/models/category.dart';

class CategoryListTile extends StatelessWidget {
  final Category category;
  final void Function()? onEdit;
  final void Function()? onDelete;

  const CategoryListTile({
    super.key,
    required this.category,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(category.name),
        subtitle: Text(
            "Created: ${category.createdAt.toLocal().toString().split(' ').first}"),
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            if (value == 'edit') {
              onEdit?.call();
            } else if (value == 'delete') {
              onDelete?.call();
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
