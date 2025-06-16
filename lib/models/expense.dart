import 'package:expense_tracking/models/category.dart';

class Expense {
  final String id;
  final String? note;
  final double amount;
  final DateTime date;
  final Category category;
  final DateTime createdAt;
  final DateTime? updatedAt;

  Expense({
    required this.id,
    this.note,
    required this.amount,
    required this.date,
    required this.category,
    required this.createdAt,
    this.updatedAt,
  });

  Expense copyWith({
    String? id,
    String? note,
    double? amount,
    DateTime? date,
    Category? category,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Expense(
      id: id ?? this.id,
      note: note ?? this.note,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      category: category ?? this.category,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
