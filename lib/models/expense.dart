import 'package:expense_tracking/models/category.dart';
import 'package:expense_tracking/utils/uuid.dart' as uuid;

class Expense {
  final String id;
  final String? note;
  final double amount;
  final DateTime date;
  final Category category;
  final DateTime createdAt;
  DateTime? updatedAt;

  Expense({
    this.note,
    required this.amount,
    required this.date,
    required this.category,
    DateTime? createdAt,
    this.updatedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        id = uuid.uuid.v4();

  Expense copyWith({
    double? amount,
    DateTime? date,
    Category? category,
    DateTime? updatedAt,
  }) {
    return Expense(
      amount: amount ?? this.amount,
      date: date ?? this.date,
      category: category ?? this.category,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Expense && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
