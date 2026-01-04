import 'package:expense_tracking/models/income.dart';
import 'package:expense_tracking/ui/provider/async_value.dart';
import 'package:expense_tracking/ui/provider/income_provider.dart';
import 'package:expense_tracking/ui/screen/income/form/income_form_modal.dart';
import 'package:expense_tracking/widgets/dialog/app_delete_dialog.dart';
import 'package:expense_tracking/widgets/app_button/app_button.dart';
import 'package:expense_tracking/widgets/pagination/paginated_list_view.dart';
import 'package:expense_tracking/utils/date_formatter.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class IncomeScreen extends StatelessWidget {
  const IncomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<IncomeProvider>();
    final incomes = provider.incomes;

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
                            "Your Income! ",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text("💰", style: TextStyle(fontSize: 24)),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Track your income wisely",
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
                        builder: (_) => const IncomeFormModal(),
                      );
                      if (result == true) {
                        provider.fetchIncomes();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Income added')),
                        );
                      }
                    },
                    label: "Add Income",
                    width: 120,
                    height: 40,
                    borderRadius: 10,
                    color: Theme.of(context).colorScheme.primary,
                    textColor: Colors.white,
                  ),
                ],
              ),
            ),

            // Income List
            if (incomes.state == AsyncValueState.loading)
              const Expanded(child: Center(child: CircularProgressIndicator()))
            else if (incomes.state == AsyncValueState.error)
              Expanded(
                child: Center(
                  child: Text(
                    'Error: ${incomes.error}',
                    style: TextStyle(color: Colors.red.shade700),
                  ),
                ),
              )
            else if (incomes.data!.isEmpty)
              const Expanded(
                child: Center(
                  child: Text(
                    "No incomes found",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                ),
              )
            else
              Expanded(
                child: PaginatedListView<Income>(
                  items: provider.paginationState.items.cast<Income>(),
                  hasMore: provider.paginationState.hasMore,
                  isLoading: provider.paginationState.isLoading,
                  onLoadMore: provider.loadMoreIncomes,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemBuilder: (context, income, index) {
                    final inc = income as Income;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: InkWell(
                        onTap: () async {
                          final result = await showModalBottomSheet<bool>(
                            context: context,
                            isScrollControlled: true,
                            builder: (_) => IncomeFormModal(initial: inc),
                          );
                          if (result == true) {
                            provider.fetchIncomes();
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Income updated')),
                            );
                          }
                        },
                        onLongPress: () async {
                          final confirm = await showDialog<bool>(
                            context: context,
                            builder: (ctx) => AppDeleteDialog(
                              title: "Income",
                              label: inc.note ?? inc.amount.toString(),
                            ),
                          );
                          if (confirm == true) {
                            await provider.deleteIncome(inc.id);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: const Text('Income deleted'),
                                action: SnackBarAction(
                                  label: 'Undo',
                                  onPressed: () async {
                                    await provider.addIncome(inc);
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
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              // Income Icon
                              Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  color:
                                      const Color(0xFF9C7FFF).withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(
                                  Icons.attach_money,
                                  color: Color(0xFF9C7FFF),
                                  size: 24,
                                ),
                              ),
                              const SizedBox(width: 12),
                              // Title and Note
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      income.note ?? 'Income',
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
                                      'Income',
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
                                    '\$${income.amount.toStringAsFixed(0)}',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF9C7FFF),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    DateFormatter.formattedDate(income.date),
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
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
