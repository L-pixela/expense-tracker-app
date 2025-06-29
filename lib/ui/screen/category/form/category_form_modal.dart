import 'package:flutter/material.dart';
import 'package:expense_tracking/models/category.dart';
import 'package:expense_tracking/data/repository/category_repository.dart';
import 'package:expense_tracking/data/local/local_category_repository.dart';
import 'category_form.dart';

class CategoryFormModal extends StatelessWidget {
  final Category? initial;

  const CategoryFormModal({super.key, this.initial});

  @override
  Widget build(BuildContext context) {
    final CategoryRepository repo = LocalCategoryRepository();

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 20,
        right: 20,
        top: 20,
      ),
      child: FractionallySizedBox(
        heightFactor: 0.6,
        child: CategoryForm(
          initial: initial,
          onSubmit: (category) async {
            if (initial == null) {
              await repo.addCategory(category);
            } else {
              await repo.updateCategory(category);
            }
            Navigator.pop(context, true);
          },
        ),
      ),
    );
  }
}
