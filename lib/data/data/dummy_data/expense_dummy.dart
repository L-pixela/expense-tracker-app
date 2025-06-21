import 'package:expense_tracking/models/expense.dart';

final List<Expense> dummyExpenses = [
  Expense(
    id: 'exp_001',
    note: 'Lunch at Subway',
    amount: 8.50,
    date: DateTime.now().subtract(Duration(days: 2)),
    categoryId: 'cat_food',
    createdAt: DateTime.now().subtract(Duration(days: 2)),
  ),
  Expense(
    id: 'exp_002',
    note: 'Uber to office',
    amount: 3.75,
    date: DateTime.now().subtract(Duration(days: 1)),
    categoryId: 'cat_transport',
    createdAt: DateTime.now().subtract(Duration(days: 1)),
  ),
  Expense(
    id: 'exp_003',
    note: 'Movie night',
    amount: 12.00,
    date: DateTime.now().subtract(Duration(days: 3)),
    categoryId: 'cat_entertainment',
    createdAt: DateTime.now().subtract(Duration(days: 3)),
  ),
  Expense(
    id: 'exp_004',
    note: 'Dinner at local restaurant',
    amount: 18.90,
    date: DateTime.now().subtract(Duration(days: 1)),
    categoryId: 'cat_food',
    createdAt: DateTime.now().subtract(Duration(days: 1)),
  ),
];
