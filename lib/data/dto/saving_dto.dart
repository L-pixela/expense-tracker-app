import 'package:expense_tracking/models/saving.dart';

class SavingDto {
  static Map<String, dynamic> toJson(Saving model) {
    return {
      'id': model.id,
      'title': model.title,
      'targetAmount': model.targetAmount,
      'savedAmount': model.savedAmount,
      'createdAt': model.createdAt.toIso8601String(),
      'updatedAt': model.updatedAt?.toIso8601String(),
    };
  }

  static Saving fromJson(Map<String, dynamic> json) {
    return Saving(
      id: json['id'],
      title: json['title'],
      targetAmount: (json['targetAmount'] as num).toDouble(),
      savedAmount: (json['savedAmount'] as num).toDouble(),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt:
          json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
    );
  }
}
