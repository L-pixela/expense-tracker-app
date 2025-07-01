import 'package:expense_tracking/ui/provider/async_value.dart';
import 'package:expense_tracking/ui/provider/expense_provider.dart';
import 'package:expense_tracking/ui/screen/expense/form/expense_form_modal.dart';
import 'package:expense_tracking/ui/screen/expense/form/expense_list_tile.dart';
import 'package:expense_tracking/widgets/dialog/app_delete_dialog.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ExpenseScreen extends StatelessWidget {
  const ExpenseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ExpenseProvider>();
    final expenses = provider.expenses;

    return Stack(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text("Expense List", style: TextStyle(fontSize: 20)),
            ),
            if (expenses.state == AsyncValueState.loading)
              const Expanded(child: Center(child: CircularProgressIndicator()))
            else if (expenses.state == AsyncValueState.error)
              Expanded(child: Center(child: Text('Error: ${expenses.error}')))
            else if (expenses.data!.isEmpty)
              const Expanded(child: Center(child: Text("No expenses found")))
            else
              Expanded(
                child: ListView.builder(
                  itemCount: expenses.data!.length,
                  itemBuilder: (context, index) {
                    final expense = expenses.data![index];
                    return ExpenseListTile(
                      expense: expense,
                      onEdit: () async {
                        final result = await showModalBottomSheet<bool>(
                          context: context,
                          isScrollControlled: true,
                          builder: (_) => ExpenseFormModal(initial: expense),
                        );
                        if (result == true) {
                          provider.fetchExpenses();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Expense updated')),
                          );
                        }
                      },
                      onDelete: () async {
                        final confirm = await showDialog<bool>(
                          context: context,
                          builder: (ctx) => AppDeleteDialog(
                            title: "Expense",
                            label: expense.note ?? expense.amount.toString(),
                          ),
                        );
                        if (confirm == true) {
                          await provider.deleteExpense(expense.id);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Expense deleted'),
                              action: SnackBarAction(
                                label: 'Undo',
                                onPressed: () async {
                                  await provider.addExpense(expense);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Undo successful'),
                                    ),
                                  );
                                },
                              ),
                            ),
                          );
                        }
                      },
                    );
                  },
                ),
              ),
          ],
        ),
        // FloatingActionButton
        Positioned(
          bottom: 16,
          right: 16,
          child: FloatingActionButton(
            onPressed: () async {
              final result = await showModalBottomSheet<bool>(
                context: context,
                isScrollControlled: true,
                builder: (_) => const ExpenseFormModal(),
              );
              if (result == true) {
                provider.fetchExpenses();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Expense added')),
                );
              }
            },
            shape: const CircleBorder(),
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            child: const Icon(Icons.add),
          ),
        ),
      ],
    );
  }
}
