import 'package:expense_tracking/models/expense.dart';

final List<Expense> dummyExpenses = [
  Expense(
    id: 1,
    note: 'Lunch at Subway',
    amount: 8.50,
    date: DateTime.now().subtract(Duration(days: 2)),
    categoryId: 1,
    createdAt: DateTime.now().subtract(Duration(days: 2)),
  ),
  Expense(
    id: 2,
    note: 'Uber to office',
    amount: 3.75,
    date: DateTime.now().subtract(Duration(days: 1)),
    categoryId: 2,
    createdAt: DateTime.now().subtract(Duration(days: 1)),
  ),
  Expense(
    id: 3,
    note: 'Movie night',
    amount: 12.00,
    date: DateTime.now().subtract(Duration(days: 3)),
    categoryId: 3,
    createdAt: DateTime.now().subtract(Duration(days: 3)),
  ),
  Expense(
    id: 4,
    note: 'Dinner at local restaurant',
    amount: 18.90,
    date: DateTime.now().subtract(Duration(days: 1)),
    categoryId: 1,
    createdAt: DateTime.now().subtract(Duration(days: 1)),
  ),
];
