import 'package:flutter/material.dart';
import 'package:expense_tracking/models/expense.dart';
import 'package:expense_tracking/models/category.dart';
import 'package:expense_tracking/widgets/app_button/app_button.dart';
import 'package:expense_tracking/utils/category_helper.dart';

class ExpenseForm extends StatefulWidget {
  final Expense? initial;
  final List<Category> categories;
  final void Function(Expense expense) onSubmit;

  const ExpenseForm({
    super.key,
    this.initial,
    required this.categories,
    required this.onSubmit,
  });

  @override
  State<ExpenseForm> createState() => _ExpenseFormState();
}

class _ExpenseFormState extends State<ExpenseForm> {
  final _formKey = GlobalKey<FormState>();

  late String? note;
  late double amount;
  late DateTime date;
  int? categoryId;

  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final init = widget.initial;
    note = init?.note;
    amount = init?.amount ?? 0;
    date = init?.date ?? DateTime.now();
    categoryId = init?.categoryId;

    _amountController.text = amount != 0 ? amount.toString() : '';
    _dateController.text = _formatDate(date);
  }

  String _formatDate(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: date,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        date = picked;
        _dateController.text = _formatDate(picked);
      });
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      final now = DateTime.now();
      final expense = Expense(
        id: widget.initial?.id ?? now.millisecondsSinceEpoch,
        note: note,
        amount: amount,
        date: date,
        categoryId: categoryId!,
        createdAt: widget.initial?.createdAt ?? now,
        updatedAt: widget.initial != null ? now : null,
      );

      widget.onSubmit(expense);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Wrap(
        runSpacing: 16,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.initial == null ? 'Add Expense' : 'Edit Expense',
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.of(context).pop(),
                tooltip: 'Close',
              ),
            ],
          ),

          // Category dropdown
          Align(
            alignment: Alignment.centerLeft,
            child: const Text(
              'Category',
              style: TextStyle(
                fontWeight: FontWeight.normal,
                fontSize: 12,
                color: Color(0xFF808080),
              ),
            ),
          ),
          DropdownButtonFormField<int>(
            value: categoryId,
            decoration: const InputDecoration(
              hintText: "Choose your Category",
              border: OutlineInputBorder(),
            ),
            items: widget.categories
                .map((cat) => DropdownMenuItem<int>(
                      value: cat.id,
                      child: Row(
                        children: [
                          Icon(
                            cat.icon != null
                                ? CategoryHelper.stringToIcon(cat.icon)!
                                : Icons.category,
                            size: 20,
                            color: cat.color != null
                                ? CategoryHelper.intToColor(cat.color)
                                : Colors.grey,
                          ),
                          const SizedBox(width: 12),
                          Text(cat.name),
                        ],
                      ),
                    ))
                .toList(),
            onChanged: (val) => setState(() => categoryId = val),
            validator: (val) => val == null ? 'Please select a category' : null,
          ),

          // Amount input
          Align(
            alignment: Alignment.centerLeft,
            child: const Text(
              'Amount',
              style: TextStyle(
                fontWeight: FontWeight.normal,
                fontSize: 12,
                color: Color(0xFF808080),
              ),
            ),
          ),
          TextFormField(
            controller: _amountController,
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              hintText: 'Amount',
              border: OutlineInputBorder(),
            ),
            validator: (val) {
              if (val == null || val.trim().isEmpty) {
                return 'Amount is required';
              }
              final parsed = double.tryParse(val);
              if (parsed == null || parsed <= 0) return 'Enter a valid amount';
              return null;
            },
            onSaved: (val) => amount = double.parse(val!.trim()),
          ),

          // Note input
          Align(
            alignment: Alignment.centerLeft,
            child: const Text(
              'Note (Optional)',
              style: TextStyle(
                fontWeight: FontWeight.normal,
                fontSize: 12,
                color: Color(0xFF808080),
              ),
            ),
          ),
          TextFormField(
            initialValue: note,
            decoration: const InputDecoration(
              hintText: 'Note (optional)',
              border: OutlineInputBorder(),
            ),
            onSaved: (val) => note = val?.trim(),
          ),

          // Date picker
          Align(
            alignment: Alignment.centerLeft,
            child: const Text(
              'Date',
              style: TextStyle(
                fontWeight: FontWeight.normal,
                fontSize: 12,
                color: Color(0xFF808080),
              ),
            ),
          ),
          TextFormField(
            controller: _dateController,
            readOnly: true,
            onTap: _pickDate,
            decoration: const InputDecoration(
              hintText: 'Date',
              border: OutlineInputBorder(),
              suffixIcon: Icon(Icons.calendar_today),
            ),
          ),

          // Submit button
          SizedBox(
            width: double.infinity,
            child: AppButton(
              onPressed: _submitForm,
              label: widget.initial == null ? 'Add Expense' : 'Update Expense',
            ),
          ),
        ],
      ),
    );
  }
}
