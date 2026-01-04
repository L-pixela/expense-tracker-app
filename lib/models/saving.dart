enum GoalType {
  savings,
  debtReduction,
  spendingReduction,
  incomeIncrease,
}

enum GoalPriority {
  low,
  medium,
  high,
}

class Saving {
  final int id;
  final String title;
  final String? description;
  final GoalType type;
  final double targetAmount;
  final double savedAmount;
  final DateTime? targetDate;
  final int? categoryId;
  final GoalPriority priority;
  final String? icon;
  final bool isCompleted;
  final DateTime createdAt;
  final DateTime? updatedAt;

  Saving({
    required this.id,
    required this.title,
    this.description,
    this.type = GoalType.savings,
    required this.targetAmount,
    required this.savedAmount,
    this.targetDate,
    this.categoryId,
    this.priority = GoalPriority.medium,
    this.icon,
    this.isCompleted = false,
    required this.createdAt,
    this.updatedAt,
  });

  Saving copyWith({
    int? id,
    String? title,
    String? description,
    GoalType? type,
    double? targetAmount,
    double? savedAmount,
    DateTime? targetDate,
    int? categoryId,
    GoalPriority? priority,
    String? icon,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Saving(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      type: type ?? this.type,
      targetAmount: targetAmount ?? this.targetAmount,
      savedAmount: savedAmount ?? this.savedAmount,
      targetDate: targetDate ?? this.targetDate,
      categoryId: categoryId ?? this.categoryId,
      priority: priority ?? this.priority,
      icon: icon ?? this.icon,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'type': type.index,
      'targetAmount': targetAmount,
      'savedAmount': savedAmount,
      'targetDate': targetDate?.toIso8601String(),
      'categoryId': categoryId,
      'priority': priority.index,
      'icon': icon,
      'isCompleted': isCompleted ? 1 : 0,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  factory Saving.fromJson(Map<String, dynamic> json) {
    return Saving(
      id: json['id'] as int,
      title: json['title'] as String,
      description: json['description'] as String?,
      type: GoalType.values[json['type'] as int? ?? 0],
      targetAmount: (json['targetAmount'] as num).toDouble(),
      savedAmount: (json['savedAmount'] as num).toDouble(),
      targetDate: json['targetDate'] != null
          ? DateTime.parse(json['targetDate'] as String)
          : null,
      categoryId: json['categoryId'] as int?,
      priority: GoalPriority.values[json['priority'] as int? ?? 1],
      icon: json['icon'] as String?,
      isCompleted: (json['isCompleted'] as int?) == 1,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : null,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Saving &&
        other.id == id &&
        other.title == title &&
        other.description == description &&
        other.type == type &&
        other.targetAmount == targetAmount &&
        other.savedAmount == savedAmount &&
        other.priority == priority &&
        other.isCompleted == isCompleted;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      title,
      description,
      type,
      targetAmount,
      savedAmount,
      priority,
      isCompleted,
    );
  }

  @override
  String toString() {
    return 'Saving(id: $id, title: $title, type: $type, targetAmount: $targetAmount, savedAmount: $savedAmount)';
  }

  /// Calculate progress percentage (0-100)
  double get progressPercentage {
    if (targetAmount <= 0) return 0;
    return (savedAmount / targetAmount * 100).clamp(0, 100);
  }

  /// Check if saving goal is reached
  bool get isGoalReached => savedAmount >= targetAmount;

  /// Calculate remaining amount to reach goal
  double get remainingAmount {
    final remaining = targetAmount - savedAmount;
    return remaining > 0 ? remaining : 0;
  }

  /// Get type label
  String get typeLabel {
    switch (type) {
      case GoalType.savings:
        return 'Savings Goal';
      case GoalType.debtReduction:
        return 'Debt Reduction';
      case GoalType.spendingReduction:
        return 'Spending Reduction';
      case GoalType.incomeIncrease:
        return 'Income Increase';
    }
  }

  /// Get priority label
  String get priorityLabel {
    switch (priority) {
      case GoalPriority.low:
        return 'Low';
      case GoalPriority.medium:
        return 'Medium';
      case GoalPriority.high:
        return 'High';
    }
  }

  /// Check if goal has deadline
  bool get hasDeadline => targetDate != null;

  /// Check if goal is overdue
  bool get isOverdue {
    if (targetDate == null || isGoalReached) return false;
    return DateTime.now().isAfter(targetDate!);
  }

  /// Get days until deadline
  int? get daysUntilDeadline {
    if (targetDate == null) return null;
    return targetDate!.difference(DateTime.now()).inDays;
  }
}
