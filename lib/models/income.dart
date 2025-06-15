import 'package:expense_tracking/utils/uuid.dart';

class Income {
  final String id;
  final String? note;
  final double amount;
  final DateTime date;
  final DateTime createdAt;
  DateTime? updatedAt;

  Income({
    this.note,
    required this.amount,
    required this.date,
    DateTime? createdAt,
    this.updatedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        id = uuid.v4();
}
