import 'package:expense_tracking/models/category.dart';
import 'package:expense_tracking/models/expense.dart';

class ExpenseDto {
  static Map<String, dynamic> toJson(Expense model) {
    return {
      'id': model.id,
      'note': model.note,
      'amount': model.amount,
      'date': model.date.toIso8601String(),
      'category_id': model.category.id,
      'createdAt': model.createdAt.toIso8601String(),
      'updatedAt': model.updatedAt?.toIso8601String(),
    };
  }

  static Expense fromJson(Map<String, dynamic> json, Category category) {
    return Expense(
      id: json['id'],
      amount: json['amount'],
      date: DateTime.parse(json['date']),
      category: category,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt:
          json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
    );
  }
}
