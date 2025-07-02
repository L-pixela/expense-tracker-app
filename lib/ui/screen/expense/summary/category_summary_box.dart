import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:expense_tracking/ui/provider/expense_provider.dart';

class CategorySummaryBox extends StatefulWidget {
  final int categoryId;
  final String categoryName;

  const CategorySummaryBox({
    super.key,
    required this.categoryId,
    required this.categoryName,
  });

  @override
  State<CategorySummaryBox> createState() => _CategorySummaryBoxState();
}

class _CategorySummaryBoxState extends State<CategorySummaryBox> {
  double _categoryTotal = 0.0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCategorySummary();
  }

  Future<void> _loadCategorySummary() async {
    final provider = Provider.of<ExpenseProvider>(context, listen: false);
    await provider.expenseSumByCategory(widget.categoryId);
    setState(() {
      _categoryTotal = provider.total;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.categoryName,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '\$${_categoryTotal.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: Colors.green[700],
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ),
      ),
    );
  }
}
