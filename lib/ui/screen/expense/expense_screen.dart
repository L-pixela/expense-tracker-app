import 'package:expense_tracking/models/expense.dart';
import 'package:expense_tracking/ui/provider/async_value.dart';
import 'package:expense_tracking/ui/provider/expense_provider.dart';
import 'package:expense_tracking/ui/screen/expense/expense_list_item.dart';
import 'package:expense_tracking/ui/screen/expense/form/expense_form_modal.dart';
import 'package:expense_tracking/widgets/app_button/app_button.dart';
import 'package:expense_tracking/widgets/dialog/app_delete_dialog.dart';
import 'package:expense_tracking/widgets/pagination/paginated_list_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ExpenseScreen extends StatelessWidget {
  const ExpenseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ExpenseProvider>();
    final expenses = provider.expenses;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with greeting and add button
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            "Your Expenses! ",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text("👋", style: TextStyle(fontSize: 24)),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Track your expenses wisely",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                  AppButton(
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
                    label: "Add Expense",
                    width: 120,
                    height: 40,
                    borderRadius: 10,
                    color: Theme.of(context).colorScheme.primary,
                    textColor: Colors.white,
                  ),
                ],
              ),
            ),

            // Expense List
            if (expenses.state == AsyncValueState.loading)
              const Expanded(child: Center(child: CircularProgressIndicator()))
            else if (expenses.state == AsyncValueState.error)
              Expanded(child: Center(child: Text('Error: ${expenses.error}')))
            else if (expenses.data!.isEmpty)
              const Expanded(child: Center(child: Text("No expenses found")))
            else
              Expanded(
                child: PaginatedListView<Expense>(
                  items: provider.paginationState.items.cast<Expense>(),
                  hasMore: provider.paginationState.hasMore,
                  isLoading: provider.paginationState.isLoading,
                  onLoadMore: provider.loadMoreExpenses,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemBuilder: (context, expense, index) {
                    return ExpenseListItem(
                      expense: expense as Expense,
                      onEdit: () async {
                        final result = await showModalBottomSheet<bool>(
                          context: context,
                          isScrollControlled: true,
                          builder: (_) =>
                              ExpenseFormModal(initial: expense as Expense),
                        );
                        if (result == true) {
                          provider.fetchExpenses();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Expense updated')),
                          );
                        }
                      },
                      onDelete: () async {
                        final exp = expense as Expense;
                        final confirm = await showDialog<bool>(
                          context: context,
                          builder: (ctx) => AppDeleteDialog(
                            title: "Expense",
                            label: exp.note ?? exp.amount.toString(),
                          ),
                        );
                        if (confirm == true) {
                          await provider.deleteExpense(exp.id);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Expense deleted'),
                              action: SnackBarAction(
                                label: 'Undo',
                                onPressed: () async {
                                  await provider.addExpense(exp);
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
      ),
    );
  }
}
