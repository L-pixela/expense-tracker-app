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

  Budget copyWith({
    int? id,
    double? amount,
    int? categoryId,
    DateTime? fromDate,
    DateTime? toDate,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Budget(
      id: id ?? this.id,
      amount: amount ?? this.amount,
      categoryId: categoryId ?? this.categoryId,
      fromDate: fromDate ?? this.fromDate,
      toDate: toDate ?? this.toDate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'amount': amount,
      'categoryId': categoryId,
      'fromDate': fromDate.toIso8601String(),
      'toDate': toDate.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  factory Budget.fromJson(Map<String, dynamic> json) {
    return Budget(
      id: json['id'] as int,
      amount: (json['amount'] as num).toDouble(),
      categoryId: json['categoryId'] as int,
      fromDate: DateTime.parse(json['fromDate'] as String),
      toDate: DateTime.parse(json['toDate'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : null,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Budget &&
        other.id == id &&
        other.amount == amount &&
        other.categoryId == categoryId &&
        other.fromDate == fromDate &&
        other.toDate == toDate &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      amount,
      categoryId,
      fromDate,
      toDate,
      createdAt,
      updatedAt,
    );
  }

  @override
  String toString() {
    return 'Budget(id: $id, amount: $amount, categoryId: $categoryId, fromDate: $fromDate, toDate: $toDate)';
  }
}
