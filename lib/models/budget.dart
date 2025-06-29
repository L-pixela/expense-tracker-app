class Budget {
  final int id;
  final double amount;
  final int categoryId;
  final DateTime fromDate;
  final DateTime toDate;
  final DateTime createdAt;
  final DateTime? updatedAt;

  Budget({
    required this.id,
    required this.amount,
    required this.categoryId,
    required this.fromDate,
    required this.toDate,
    required this.createdAt,
    this.updatedAt,
  });
}
