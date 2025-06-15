import 'package:expense_tracking/utils/uuid.dart';

class Saving {
  final String id;
  final String title;
  final double targetAmount;
  final double savedAmount;
  final DateTime createdAt;
  DateTime? updatedAt;

  Saving({
    required this.title,
    required this.targetAmount,
    required this.savedAmount,
    DateTime? createdAt,
    this.updatedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        id = uuid.v4();
}
