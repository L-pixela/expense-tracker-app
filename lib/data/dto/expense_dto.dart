import 'package:expense_tracking/models/expense.dart';

class ExpenseDto {
  static Map<String, dynamic> toJson(Expense model) {
    return {
      'id': model.id,
      'note': model.note,
      'amount': model.amount,
      'date': model.date.toIso8601String(),
      'category_id': model.categoryId,
      'createdAt': model.createdAt.toIso8601String(),
      'updatedAt': model.updatedAt?.toIso8601String(),
    };
  }

  static Expense fromJson(Map<String, dynamic> json) {
    return Expense(
      id: json['id'],
      amount: (json['amount'] as num).toDouble(),
      note: json['note'],
      date: DateTime.parse(json['date']),
      categoryId: json['category_id'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt:
          json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
    );
  }
}
