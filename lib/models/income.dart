class Income {
  final String id;
  final String? note;
  final double amount;
  final DateTime date;
  final DateTime createdAt;
  final DateTime? updatedAt;

  Income({
    required this.id,
    this.note,
    required this.amount,
    required this.date,
    required this.createdAt,
    this.updatedAt,
  });
}
