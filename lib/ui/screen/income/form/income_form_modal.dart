import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:expense_tracking/models/income.dart';
import 'package:expense_tracking/ui/provider/income_provider.dart';
import 'income_form.dart';

class IncomeFormModal extends StatelessWidget {
  final Income? initial;

  const IncomeFormModal({super.key, this.initial});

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
        heightFactor: 0.9,
        child: IncomeForm(
          initial: initial,
          onSubmit: (income) async {
            final incomeProvider = context.read<IncomeProvider>();
            if (initial == null) {
              await incomeProvider.addIncome(income);
            } else {
              await incomeProvider.updateIncome(income);
            }
            Navigator.pop(context, true); // Return true to signal completion
          },
        ),
      ),
    );
  }
}
