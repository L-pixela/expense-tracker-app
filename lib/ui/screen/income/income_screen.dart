import 'package:expense_tracking/ui/provider/async_value.dart';
import 'package:expense_tracking/ui/provider/income_provider.dart';
import 'package:expense_tracking/ui/screen/income/form/income_form_modal.dart';
import 'package:expense_tracking/ui/screen/income/form/income_list_tile.dart';
import 'package:expense_tracking/widgets/dialog/app_delete_dialog.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class IncomeScreen extends StatelessWidget {
  const IncomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<IncomeProvider>();
    final incomes = provider.incomes;

    return Stack(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text("Income List", style: TextStyle(fontSize: 20)),
            ),
            if (incomes.state == AsyncValueState.loading)
              const Expanded(child: Center(child: CircularProgressIndicator()))
            else if (incomes.state == AsyncValueState.error)
              Expanded(child: Center(child: Text('Error: ${incomes.error}')))
            else if (incomes.data!.isEmpty)
              const Expanded(child: Center(child: Text("No incomes found")))
            else
              Expanded(
                child: ListView.builder(
                  itemCount: incomes.data!.length,
                  itemBuilder: (context, index) {
                    final income = incomes.data![index];
                    return IncomeListTile(
                      income: income,
                      onEdit: () async {
                        final result = await showModalBottomSheet<bool>(
                          context: context,
                          isScrollControlled: true,
                          builder: (_) => IncomeFormModal(initial: income),
                        );
                        if (result == true) {
                          provider.fetchIncomes();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Income updated')),
                          );
                        }
                      },
                      onDelete: () async {
                        final confirm = await showDialog<bool>(
                          context: context,
                          builder: (ctx) => AppDeleteDialog(
                            title: "Income",
                            label: income.note ?? income.amount.toString(),
                          ),
                        );
                        if (confirm == true) {
                          await provider.deleteIncome(income.id);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Income deleted'),
                              action: SnackBarAction(
                                label: 'Undo',
                                onPressed: () async {
                                  await provider.addIncome(income);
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
                builder: (_) => const IncomeFormModal(),
              );
              if (result == true) {
                provider.fetchIncomes();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Income added')),
                );
              }
            },
            shape: const CircleBorder(),
            backgroundColor: Colors.green, // Changed to green for income
            foregroundColor: Colors.white,
            child: const Icon(Icons.add),
          ),
        ),
      ],
    );
  }
}
