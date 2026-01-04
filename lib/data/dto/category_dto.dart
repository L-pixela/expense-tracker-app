import 'package:expense_tracking/models/category.dart';

class CategoryDto {
  static Map<String, dynamic> toJson(Category model) {
    return {
      'id': model.id,
      'name': model.name,
      'color': model.color,
      'icon': model.icon,
      'createdAt': model.createdAt.toIso8601String(),
      'updatedAt': model.updatedAt?.toIso8601String(),
    };
  }

  static Category fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'],
      name: json['name'],
      color: json['color'] as int?,
      icon: json['icon'] as String?,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt:
          json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
    );
  }
}
