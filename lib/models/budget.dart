enum BudgetPeriod {
  daily,
  weekly,
  monthly,
  quarterly,
  yearly,
  custom,
}

class Budget {
  final int id;
  final String? name;
  final double amount;
  final int categoryId;
  final DateTime fromDate;
  final DateTime toDate;
  final BudgetPeriod period;
  final List<int> alertThresholds; // e.g., [50, 75, 90]
  final bool rolloverEnabled;
  final bool isActive;
  final DateTime createdAt;
  final DateTime? updatedAt;

  Budget({
    required this.id,
    this.name,
    required this.amount,
    required this.categoryId,
    required this.fromDate,
    required this.toDate,
    this.period = BudgetPeriod.monthly,
    this.alertThresholds = const [50, 75, 90],
    this.rolloverEnabled = false,
    this.isActive = true,
    required this.createdAt,
    this.updatedAt,
  });

  Budget copyWith({
    int? id,
    String? name,
    double? amount,
    int? categoryId,
    DateTime? fromDate,
    DateTime? toDate,
    BudgetPeriod? period,
    List<int>? alertThresholds,
    bool? rolloverEnabled,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Budget(
      id: id ?? this.id,
      name: name ?? this.name,
      amount: amount ?? this.amount,
      categoryId: categoryId ?? this.categoryId,
      fromDate: fromDate ?? this.fromDate,
      toDate: toDate ?? this.toDate,
      period: period ?? this.period,
      alertThresholds: alertThresholds ?? this.alertThresholds,
      rolloverEnabled: rolloverEnabled ?? this.rolloverEnabled,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'amount': amount,
      'categoryId': categoryId,
      'fromDate': fromDate.toIso8601String(),
      'toDate': toDate.toIso8601String(),
      'period': period.index,
      'alertThresholds': alertThresholds.join(','),
      'rolloverEnabled': rolloverEnabled ? 1 : 0,
      'isActive': isActive ? 1 : 0,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  factory Budget.fromJson(Map<String, dynamic> json) {
    return Budget(
      id: json['id'] as int,
      name: json['name'] as String?,
      amount: (json['amount'] as num).toDouble(),
      categoryId: json['categoryId'] as int,
      fromDate: DateTime.parse(json['fromDate'] as String),
      toDate: DateTime.parse(json['toDate'] as String),
      period: BudgetPeriod.values[json['period'] as int? ?? 2],
      alertThresholds: json['alertThresholds'] != null
          ? (json['alertThresholds'] as String)
              .split(',')
              .map((e) => int.parse(e))
              .toList()
          : [50, 75, 90],
      rolloverEnabled: (json['rolloverEnabled'] as int?) == 1,
      isActive: (json['isActive'] as int?) == 1,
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
        other.name == name &&
        other.amount == amount &&
        other.categoryId == categoryId &&
        other.fromDate == fromDate &&
        other.toDate == toDate &&
        other.period == period &&
        other.rolloverEnabled == rolloverEnabled &&
        other.isActive == isActive;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      name,
      amount,
      categoryId,
      fromDate,
      toDate,
      period,
      rolloverEnabled,
      isActive,
    );
  }

  @override
  String toString() {
    return 'Budget(id: $id, name: $name, amount: $amount, categoryId: $categoryId, period: $period)';
  }

  /// Get period label
  String get periodLabel {
    switch (period) {
      case BudgetPeriod.daily:
        return 'Daily';
      case BudgetPeriod.weekly:
        return 'Weekly';
      case BudgetPeriod.monthly:
        return 'Monthly';
      case BudgetPeriod.quarterly:
        return 'Quarterly';
      case BudgetPeriod.yearly:
        return 'Yearly';
      case BudgetPeriod.custom:
        return 'Custom';
    }
  }
}
