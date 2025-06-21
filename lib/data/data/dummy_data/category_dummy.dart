import 'package:expense_tracking/models/category.dart';

final List<Category> dummyCategories = [
  Category(
    id: 'cat_food',
    name: 'Food',
    createdAt: DateTime.now().subtract(Duration(days: 10)),
  ),
  Category(
    id: 'cat_transport',
    name: 'Transport',
    createdAt: DateTime.now().subtract(Duration(days: 8)),
  ),
  Category(
    id: 'cat_entertainment',
    name: 'Entertainment',
    createdAt: DateTime.now().subtract(Duration(days: 6)),
  ),
];
