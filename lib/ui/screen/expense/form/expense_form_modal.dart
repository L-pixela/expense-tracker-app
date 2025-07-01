import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:expense_tracking/models/expense.dart';
import 'package:expense_tracking/ui/provider/expense_provider.dart';
import 'package:expense_tracking/ui/provider/category_provider.dart';
import 'expense_form.dart';

class ExpenseFormModal extends StatelessWidget {
  final Expense? initial;

  const ExpenseFormModal({super.key, this.initial});

  @override
  Widget build(BuildContext context) {
    final categoryProvider = context.watch<CategoryProvider>();
    final categories = categoryProvider.categories.data;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 20,
        right: 20,
        top: 20,
      ),
      child: FractionallySizedBox(
        heightFactor: 0.9,
        child: ExpenseForm(
          initial: initial,
          categories: categories!,
          onSubmit: (expense) async {
            final expenseProvider = context.read<ExpenseProvider>();
            if (initial == null) {
              await expenseProvider.addExpense(expense);
            } else {
              await expenseProvider.updateExpense(expense);
            }
            Navigator.pop(context, true); // Return true to signal completion
          },
        ),
      ),
    );
  }
}
