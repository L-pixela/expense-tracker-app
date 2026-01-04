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

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Expense &&
        other.id == id &&
        other.note == note &&
        other.amount == amount &&
        other.date == date &&
        other.categoryId == categoryId &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      note,
      amount,
      date,
      categoryId,
      createdAt,
      updatedAt,
    );
  }

  @override
  String toString() {
    return 'Expense(id: $id, amount: $amount, date: $date, categoryId: $categoryId, note: $note)';
  }
}
