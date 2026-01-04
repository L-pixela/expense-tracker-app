import 'package:expense_tracking/models/budget.dart';
import 'package:expense_tracking/models/category.dart';
import 'package:expense_tracking/ui/provider/budget_provider.dart';
import 'package:expense_tracking/ui/provider/category_provider.dart';
import 'package:expense_tracking/utils/category_helper.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BudgetFormScreen extends StatefulWidget {
  final Budget? initialBudget;

  const BudgetFormScreen({super.key, this.initialBudget});

  @override
  State<BudgetFormScreen> createState() => _BudgetFormScreenState();
}

class _BudgetFormScreenState extends State<BudgetFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _nameController = TextEditingController();

  int? _selectedCategoryId;
  BudgetPeriod _selectedPeriod = BudgetPeriod.monthly;
  DateTime _startDate = DateTime.now();
  DateTime _endDate = DateTime.now().add(const Duration(days: 30));
  List<int> _alertThresholds = [75, 90];
  bool _rolloverEnabled = false;
  bool _isActive = true;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.initialBudget != null) {
      _loadBudget(widget.initialBudget!);
    }
  }

  void _loadBudget(Budget budget) {
    _amountController.text = budget.amount.toStringAsFixed(0);
    _nameController.text = budget.name ?? '';
    _selectedCategoryId = budget.categoryId;
    _selectedPeriod = budget.period;
    _startDate = budget.fromDate;
    _endDate = budget.toDate;
    _alertThresholds = budget.alertThresholds;
    _rolloverEnabled = budget.rolloverEnabled;
    _isActive = budget.isActive;
  }

  @override
  void dispose() {
    _amountController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  void _updateDatesByPeriod() {
    final now = DateTime.now();
    switch (_selectedPeriod) {
      case BudgetPeriod.daily:
        _startDate = DateTime(now.year, now.month, now.day);
        _endDate = _startDate;
        break;
      case BudgetPeriod.weekly:
        _startDate = DateTime(now.year, now.month, now.day);
        _endDate = _startDate.add(const Duration(days: 7));
        break;
      case BudgetPeriod.monthly:
        _startDate = DateTime(now.year, now.month, 1);
        _endDate = DateTime(now.year, now.month + 1, 0);
        break;
      case BudgetPeriod.quarterly:
        final quarter = ((now.month - 1) ~/ 3) + 1;
        _startDate = DateTime(now.year, (quarter - 1) * 3 + 1, 1);
        _endDate = DateTime(now.year, quarter * 3 + 1, 0);
        break;
      case BudgetPeriod.yearly:
        _startDate = DateTime(now.year, 1, 1);
        _endDate = DateTime(now.year, 12, 31);
        break;
      case BudgetPeriod.custom:
        // Keep current dates
        break;
    }
    setState(() {});
  }

  Future<void> _saveBudget() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedCategoryId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a category')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final provider = context.read<BudgetProvider>();
      final budget = Budget(
        id: widget.initialBudget?.id ?? DateTime.now().millisecondsSinceEpoch,
        name: _nameController.text.isEmpty ? null : _nameController.text,
        amount: double.parse(_amountController.text),
        categoryId: _selectedCategoryId!,
        fromDate: _startDate,
        toDate: _endDate,
        period: _selectedPeriod,
        alertThresholds: _alertThresholds,
        rolloverEnabled: _rolloverEnabled,
        isActive: _isActive,
        createdAt: widget.initialBudget?.createdAt ?? DateTime.now(),
        updatedAt: DateTime.now(),
      );

      if (widget.initialBudget != null) {
        await provider.updateBudget(budget);
      } else {
        await provider.addBudget(budget);
      }

      if (mounted) {
        Navigator.pop(context, true);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              widget.initialBudget != null
                  ? 'Budget updated successfully'
                  : 'Budget created successfully',
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final categoryProvider = context.watch<CategoryProvider>();
    final categories = categoryProvider.categories.data ?? [];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          widget.initialBudget != null ? 'Edit Budget' : 'Create Budget',
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.purple[600],
        foregroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Budget Name (Optional)
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Budget Name (Optional)',
                hintText: 'e.g., Monthly Food Budget',
                prefixIcon: const Icon(Icons.label_outline),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Amount
            TextFormField(
              controller: _amountController,
              decoration: InputDecoration(
                labelText: 'Budget Amount *',
                hintText: '0.00',
                prefixIcon: const Icon(Icons.attach_money),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter an amount';
                }
                if (double.tryParse(value) == null) {
                  return 'Please enter a valid number';
                }
                if (double.parse(value) <= 0) {
                  return 'Amount must be greater than 0';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Category Selection
            const Text(
              'Category *',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.normal,
                color: Color(0xFF808080),
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: categories.map((category) {
                final isSelected = _selectedCategoryId == category.id;
                final color = category.color != null
                    ? CategoryHelper.intToColor(category.color)
                    : Colors.blue;

                return FilterChip(
                  label: Text(
                    category.name,
                    style: TextStyle(
                      color: isSelected ? Colors.white : color,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                  selected: isSelected,
                  selectedColor: color,
                  backgroundColor: color?.withOpacity(0.1),
                  checkmarkColor: Colors.white,
                  onSelected: (selected) {
                    setState(() {
                      _selectedCategoryId = selected ? category.id : null;
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16),

            // Period Selection
            const Text(
              'Budget Period',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.normal,
                color: Color(0xFF808080),
              ),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<BudgetPeriod>(
              value: _selectedPeriod,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: const Icon(Icons.calendar_today),
              ),
              items: BudgetPeriod.values.map((period) {
                return DropdownMenuItem(
                  value: period,
                  child: Text(_getPeriodLabel(period)),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    _selectedPeriod = value;
                    _updateDatesByPeriod();
                  });
                }
              },
            ),
            const SizedBox(height: 16),

            // Date Range Display
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Budget Period',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                      color: Color(0xFF808080),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'From: ${_startDate.toLocal().toString().split(' ')[0]}',
                          style: TextStyle(color: Colors.grey[700]),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          'To: ${_endDate.toLocal().toString().split(' ')[0]}',
                          style: TextStyle(color: Colors.grey[700]),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Alert Thresholds
            const Text(
              'Alert When Spending Reaches',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.normal,
                color: Color(0xFF808080),
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [50, 75, 90].map((threshold) {
                final isSelected = _alertThresholds.contains(threshold);
                return FilterChip(
                  label: Text(
                    '$threshold%',
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.purple[700],
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                  selected: isSelected,
                  selectedColor: Colors.purple[600],
                  backgroundColor: Colors.purple[50],
                  checkmarkColor: Colors.white,
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _alertThresholds.add(threshold);
                        _alertThresholds.sort();
                      } else {
                        _alertThresholds.remove(threshold);
                      }
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16),

            // Settings
            SwitchListTile(
              title: const Text('Rollover Unused Budget'),
              subtitle: const Text('Carry unused amount to next period'),
              value: _rolloverEnabled,
              onChanged: (value) {
                setState(() => _rolloverEnabled = value);
              },
            ),
            SwitchListTile(
              title: const Text('Active'),
              subtitle: const Text('Enable budget tracking'),
              value: _isActive,
              onChanged: (value) {
                setState(() => _isActive = value);
              },
            ),
            const SizedBox(height: 24),

            // Save Button
            SizedBox(
              height: 50,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _saveBudget,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple[600],
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: _isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Text(
                        widget.initialBudget != null
                            ? 'Update Budget'
                            : 'Create Budget',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getPeriodLabel(BudgetPeriod period) {
    switch (period) {
      case BudgetPeriod.daily:
        return 'Daily';
      case BudgetPeriod.weekly:
        return 'Weekly';
      case BudgetPeriod.monthly:
        return 'Monthly';
      case BudgetPeriod.quarterly:
        return 'Quarterly';
      case BudgetPeriod.yearly:
        return 'Yearly';
      case BudgetPeriod.custom:
        return 'Custom';
    }
  }
}
