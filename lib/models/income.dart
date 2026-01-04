class Income {
  final int id;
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

  Income copyWith({
    int? id,
    String? note,
    double? amount,
    DateTime? date,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Income(
      id: id ?? this.id,
      note: note ?? this.note,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'note': note,
      'amount': amount,
      'date': date.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  factory Income.fromJson(Map<String, dynamic> json) {
    return Income(
      id: json['id'] as int,
      note: json['note'] as String?,
      amount: (json['amount'] as num).toDouble(),
      date: DateTime.parse(json['date'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : null,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Income &&
        other.id == id &&
        other.note == note &&
        other.amount == amount &&
        other.date == date &&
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
      createdAt,
      updatedAt,
    );
  }

  @override
  String toString() {
    return 'Income(id: $id, amount: $amount, date: $date, note: $note)';
  }
}
