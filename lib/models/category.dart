import 'package:expense_tracking/utils/uuid.dart';

class Category {
  final String id;
  final String name;
  final DateTime createdAt;
  DateTime? updatedAt;

  Category({
    required this.name,
    DateTime? createdAt,
    this.updatedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        id = uuid.v4();
}
