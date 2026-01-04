import 'package:expense_tracking/ui/provider/async_value.dart';
import 'package:expense_tracking/ui/provider/category_provider.dart';
import 'package:expense_tracking/ui/provider/expense_provider.dart';
import 'package:expense_tracking/ui/provider/income_provider.dart';
import 'package:expense_tracking/utils/date_formatter.dart';
import 'package:expense_tracking/utils/category_helper.dart';
import 'package:expense_tracking/models/category.dart';
import 'package:expense_tracking/ui/screen/category/category_screen.dart';
import 'package:expense_tracking/main.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ModernDashboardScreen extends StatelessWidget {
  final VoidCallback? onSeeAllExpenses;

  const ModernDashboardScreen({super.key, this.onSeeAllExpenses});

  @override
  Widget build(BuildContext context) {
    final expenseProvider = context.watch<ExpenseProvider>();
    final incomeProvider = context.watch<IncomeProvider>();
    final expenses = expenseProvider.expenses;

    // Get totals from providers
    final totalExpenseAsync = expenseProvider.totalExpense;
    final totalIncomeAsync = incomeProvider.totalIncome;

    // Check loading states
    if (totalExpenseAsync.state == AsyncValueState.loading ||
        totalIncomeAsync.state == AsyncValueState.loading) {
      return const Scaffold(
        backgroundColor: Colors.grey,
        body: Center(child: CircularProgressIndicator()),
      );
    }

    // Check error states
    if (totalExpenseAsync.state == AsyncValueState.error ||
        totalIncomeAsync.state == AsyncValueState.error) {
      return Scaffold(
        backgroundColor: Colors.grey,
        body: Center(
          child: Text(
            'Failed to load data.\n${totalExpenseAsync.error ?? totalIncomeAsync.error}',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    final totalExpense = totalExpenseAsync.data ?? 0.0;
    final totalIncome = totalIncomeAsync.data ?? 0.0;
    final balance = totalIncome - totalExpense;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Column(
          children: [
            // App Bar
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          image: DecorationImage(
                            image: AssetImage(
                                'assets/icon/logo_transparent_Logo.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Xpend',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.purple[100],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: IconButton(
                          icon: Icon(Icons.settings,
                              color: Colors.purple[600], size: 20),
                          padding: EdgeInsets.zero,
                          onPressed: () {
                            _showQuickActionsMenu(context);
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),

                    // Balance Card
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.grey[100]!, Colors.grey[50]!],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Column(
                          children: [
                            Text(
                              'Total Balance',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '\$${balance.toStringAsFixed(0)}',
                                  style: const TextStyle(
                                    fontSize: 48,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  '.${((balance % 1) * 100).toStringAsFixed(0).padLeft(2, '0')}',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey[400],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  balance >= 0
                                      ? Icons.arrow_upward
                                      : Icons.arrow_downward,
                                  color: balance >= 0
                                      ? Colors.green[400]
                                      : Colors.red[400],
                                  size: 14,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  balance >= 0
                                      ? 'Positive balance'
                                      : 'Spending more than income',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: balance >= 0
                                        ? Colors.green[400]
                                        : Colors.red[400],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Expense and Income Buttons
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.red[50],
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.arrow_circle_down,
                                          color: Colors.red[400]),
                                      const SizedBox(width: 8),
                                      Text(
                                        'Expense',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.red[700],
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    '\$${totalExpense.toStringAsFixed(2)}',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.red[700],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.purple[50],
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.arrow_circle_up,
                                          color: Colors.purple[400]),
                                      const SizedBox(width: 8),
                                      Text(
                                        'Income',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.purple[700],
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    '\$${totalIncome.toStringAsFixed(2)}',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.purple[700],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Set Goals Card
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.shade200,
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: Colors.purple[50],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(Icons.track_changes,
                                  color: Colors.purple[600]),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Set your Goals',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Take control your spending and get your goals',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: Colors.purple[100],
                                shape: BoxShape.circle,
                              ),
                              child: Icon(Icons.add,
                                  color: Colors.purple[600], size: 20),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // History Header
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'History',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextButton(
                            onPressed: onSeeAllExpenses,
                            child: const Text(
                              'See All',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Expense List
                    if (expenses.state == AsyncValueState.loading)
                      const Center(child: CircularProgressIndicator())
                    else if (expenses.state == AsyncValueState.error)
                      Center(child: Text('Error: ${expenses.error}'))
                    else if (expenses.data!.isEmpty)
                      const Center(
                        child: Padding(
                          padding: EdgeInsets.all(24.0),
                          child: Text(
                            'No expenses found',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      )
                    else
                      Builder(
                        builder: (context) {
                          // Sort expenses by date (most recent first)
                          final sortedExpenses = List.from(expenses.data!)
                            ..sort((a, b) => (b.date ?? DateTime.now())
                                .compareTo(a.date ?? DateTime.now()));

                          return ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            itemCount: sortedExpenses.length > 5
                                ? 5
                                : sortedExpenses.length,
                            itemBuilder: (context, index) {
                              final expense = sortedExpenses[index];
                              return ModernExpenseItem(expense: expense);
                            },
                          );
                        },
                      ),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void _showQuickActionsMenu(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (context) => Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Quick Actions',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          _QuickActionTile(
            icon: Icons.category,
            title: 'Manage Categories',
            subtitle: 'Add, edit, or delete categories',
            color: Colors.blue,
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CategoryScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 8),
          _QuickActionTile(
            icon: Icons.bar_chart,
            title: 'View Analytics',
            subtitle: 'See your spending insights',
            color: Colors.purple,
            onTap: () {
              Navigator.pop(context);
              // Navigate to analytics tab (index 1)
              final mainNav =
                  context.findAncestorStateOfType<MainNavigationScreenState>();
              mainNav?.navigateToTab(1);
            },
          ),
          const SizedBox(height: 8),
          _QuickActionTile(
            icon: Icons.receipt_long,
            title: 'All Expenses',
            subtitle: 'View complete expense list',
            color: Colors.orange,
            onTap: () {
              Navigator.pop(context);
              // Navigate to expenses tab (index 2)
              final mainNav =
                  context.findAncestorStateOfType<MainNavigationScreenState>();
              mainNav?.navigateToTab(2);
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    ),
  );
}

class _QuickActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _QuickActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[200]!),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[400]),
          ],
        ),
      ),
    );
  }
}

class ModernExpenseItem extends StatefulWidget {
  final dynamic expense;

  const ModernExpenseItem({
    super.key,
    required this.expense,
  });

  @override
  State<ModernExpenseItem> createState() => _ModernExpenseItemState();
}

class _ModernExpenseItemState extends State<ModernExpenseItem> {
  // Fallback icons for categories without custom icons
  IconData _getCategoryIcon(String? category) {
    switch (category?.toLowerCase()) {
      case 'supermarket':
      case 'groceries':
      case 'food':
        return Icons.shopping_cart_outlined;
      case 'rent':
      case 'mortgage':
      case 'monthly rent payment':
        return Icons.home_outlined;
      case 'utilities':
      case 'electricity':
      case 'electricity bill':
        return Icons.bolt_outlined;
      case 'transportation':
      case 'transport':
      case 'public transit pass':
        return Icons.directions_bus_outlined;
      case 'insurance':
      case 'health insurance premiums':
        return Icons.health_and_safety_outlined;
      case 'entertainment':
      case 'movie':
      case 'movie tickets':
        return Icons.movie_outlined;
      case 'shopping':
      case 'clothing':
      case 'everyday wear':
        return Icons.shopping_bag_outlined;
      default:
        return Icons.receipt_outlined;
    }
  }

  Color _getCategoryColor(String? category) {
    switch (category?.toLowerCase()) {
      case 'supermarket':
      case 'groceries':
      case 'food':
        return Colors.orange;
      case 'rent':
      case 'mortgage':
      case 'monthly rent payment':
        return Colors.brown;
      case 'utilities':
      case 'electricity':
      case 'electricity bill':
        return Colors.yellow.shade700;
      case 'transportation':
      case 'transport':
      case 'public transit pass':
        return Colors.green;
      case 'insurance':
      case 'health insurance premiums':
        return Colors.red;
      case 'entertainment':
      case 'movie':
      case 'movie tickets':
        return Colors.indigo;
      case 'shopping':
      case 'clothing':
      case 'everyday wear':
        return Colors.cyan;
      default:
        return Colors.blue;
    }
  }

  @override
  Widget build(BuildContext context) {
    final note = widget.expense.note ?? '';
    final amount = widget.expense.amount ?? 0.0;
    final date = widget.expense.date ?? DateTime.now();
    final formattedDate = DateFormatter.formattedDate(date);

    // Watch CategoryProvider to automatically update when categories change
    final categoryProvider = context.watch<CategoryProvider>();
    final category = categoryProvider.categories.data?.firstWhere(
      (cat) => cat.id == widget.expense.categoryId,
      orElse: () => Category(
        id: 0,
        name: '...',
        createdAt: DateTime.now(),
      ),
    );

    final categoryName = category?.name ?? '...';

    // Use category's custom color/icon if available, otherwise fallback
    final categoryBaseColor = category?.color != null
        ? CategoryHelper.intToColor(category!.color)!
        : _getCategoryColor(categoryName);
    final categoryIcon = category?.icon != null
        ? CategoryHelper.stringToIcon(category!.icon)!
        : _getCategoryIcon(categoryName);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: categoryBaseColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              categoryIcon,
              color: categoryBaseColor,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  note.isEmpty ? categoryName : note,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  categoryName,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '\$${amount.toStringAsFixed(0)}',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple[600],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                formattedDate,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[500],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
