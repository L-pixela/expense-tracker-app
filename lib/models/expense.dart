class Expense {
  final int id;
  final String? note;
  final double amount;
  final DateTime date;
  final int categoryId;
  final DateTime createdAt;
  final DateTime? updatedAt;

  Expense({
    required this.id,
    this.note,
    required this.amount,
    required this.date,
    required this.categoryId,
    required this.createdAt,
    this.updatedAt,
  });

  Expense copyWith({
    int? id,
    String? note,
    double? amount,
    DateTime? date,
    int? categoryId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Expense(
      id: id ?? this.id,
      note: note ?? this.note,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      categoryId: categoryId ?? this.categoryId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
