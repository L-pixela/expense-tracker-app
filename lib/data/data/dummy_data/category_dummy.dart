import 'package:expense_tracking/models/category.dart';

final List<Category> dummyCategories = [
  Category(
    id: 1,
    name: 'Food',
    createdAt: DateTime.now().subtract(Duration(days: 10)),
  ),
  Category(
    id: 2,
    name: 'Transport',
    createdAt: DateTime.now().subtract(Duration(days: 8)),
  ),
  Category(
    id: 3,
    name: 'Entertainment',
    createdAt: DateTime.now().subtract(Duration(days: 6)),
  ),
];
