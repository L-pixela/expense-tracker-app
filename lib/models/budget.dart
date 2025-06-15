import 'package:expense_tracking/utils/uuid.dart' as uuid;
import 'package:expense_tracking/models/category.dart';

class Budget {
  final String id;
  final double amount;
  final Category category;
  final DateTime fromDate;
  final DateTime toDate;
  final DateTime createdAt;
  DateTime? updatedAt;

  Budget({
    required this.amount,
    required this.category,
    required this.fromDate,
    required this.toDate,
    DateTime? createdAt,
    this.updatedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        id = uuid.uuid.v4();
}
