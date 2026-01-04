import 'package:expense_tracking/models/budget.dart';

class BudgetDto {
  static Map<String, dynamic> toJson(Budget model) {
    return {
      'id': model.id,
      'amount': model.amount,
      'category_id': model.categoryId,
      'fromDate': model.fromDate.toIso8601String(),
      'toDate': model.toDate.toIso8601String(),
      'createdAt': model.createdAt.toIso8601String(),
      'updatedAt': model.updatedAt?.toIso8601String(),
    };
  }

  static Budget fromJson(Map<String, dynamic> json) {
    return Budget(
      id: json['id'],
      amount: (json['amount'] as num).toDouble(),
      categoryId: json['category_id'],
      fromDate: DateTime.parse(json['fromDate']),
      toDate: DateTime.parse(json['toDate']),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt:
          json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
    );
  }
}
