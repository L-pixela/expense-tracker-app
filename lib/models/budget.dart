import 'package:expense_tracking/models/category.dart';

class Budget {
  final String id;
  final double amount;
  final Category category;
  final DateTime fromDate;
  final DateTime toDate;
  final DateTime createdAt;
  final DateTime? updatedAt;

  Budget({
    required this.id,
    required this.amount,
    required this.category,
    required this.fromDate,
    required this.toDate,
    required this.createdAt,
    this.updatedAt,
  });
}
