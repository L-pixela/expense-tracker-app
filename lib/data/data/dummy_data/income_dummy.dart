import 'package:expense_tracking/models/income.dart';

final List<Income> dummyIncomes = [
  Income(
    id: 1,
    note: 'Salary for June',
    amount: 3000.00,
    date: DateTime.now().subtract(Duration(days: 25)),
    createdAt: DateTime.now().subtract(Duration(days: 25)),
  ),
  Income(
    id: 2,
    note: 'Freelance project',
    amount: 800.00,
    date: DateTime.now().subtract(Duration(days: 20)),
    createdAt: DateTime.now().subtract(Duration(days: 20)),
  ),
  Income(
    id: 3,
    note: 'Gift from friend',
    amount: 150.00,
    date: DateTime.now().subtract(Duration(days: 15)),
    createdAt: DateTime.now().subtract(Duration(days: 15)),
  ),
  Income(
    id: 4,
    note: 'Sold old bike',
    amount: 200.00,
    date: DateTime.now().subtract(Duration(days: 10)),
    createdAt: DateTime.now().subtract(Duration(days: 10)),
  ),
  Income(
    id: 5,
    note: 'Bonus',
    amount: 500.00,
    date: DateTime.now().subtract(Duration(days: 5)),
    createdAt: DateTime.now().subtract(Duration(days: 5)),
  ),
];
