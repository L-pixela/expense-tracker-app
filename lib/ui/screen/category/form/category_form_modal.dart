import 'package:expense_tracking/ui/provider/category_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:expense_tracking/models/category.dart';
import 'category_form.dart';

class CategoryFormModal extends StatelessWidget {
  final Category? initial;

  const CategoryFormModal({super.key, this.initial});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 20,
        right: 20,
        top: 20,
      ),
      child: FractionallySizedBox(
        heightFactor: 0.8,
        child: CategoryForm(
          initial: initial,
          onSubmit: (category) async {
            final provider = context.read<CategoryProvider>();
            if (initial == null) {
              await provider.addCategory(category);
            } else {
              await provider.updateCategory(category);
            }
            Navigator.pop(context,
                true); // Return true so parent can optionally handle it
          },
        ),
      ),
    );
  }
}
