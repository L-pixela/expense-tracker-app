import 'package:expense_tracking/models/income.dart';

class IncomeDto {
  static Map<String, dynamic> toJson(Income model) {
    return {
      'id': model.id,
      'note': model.note,
      'amount': model.amount,
      'date': model.date.toIso8601String(),
      'createdAt': model.createdAt.toIso8601String(),
      'updatedAt': model.updatedAt?.toIso8601String(),
    };
  }

  static Income fromJson(Map<String, dynamic> json) {
    return Income(
      id: json['id'],
      amount: (json['amount'] as num).toDouble(),
      note: json['note'],
      date: DateTime.parse(json['date']),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt:
          json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
    );
  }
}
