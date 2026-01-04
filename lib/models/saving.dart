class Saving {
  final int id;
  final String title;
  final double targetAmount;
  final double savedAmount;
  final DateTime createdAt;
  final DateTime? updatedAt;

  Saving({
    required this.id,
    required this.title,
    required this.targetAmount,
    required this.savedAmount,
    required this.createdAt,
    this.updatedAt,
  });

  Saving copyWith({
    int? id,
    String? title,
    double? targetAmount,
    double? savedAmount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Saving(
      id: id ?? this.id,
      title: title ?? this.title,
      targetAmount: targetAmount ?? this.targetAmount,
      savedAmount: savedAmount ?? this.savedAmount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'targetAmount': targetAmount,
      'savedAmount': savedAmount,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  factory Saving.fromJson(Map<String, dynamic> json) {
    return Saving(
      id: json['id'] as int,
      title: json['title'] as String,
      targetAmount: (json['targetAmount'] as num).toDouble(),
      savedAmount: (json['savedAmount'] as num).toDouble(),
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
        other.targetAmount == targetAmount &&
        other.savedAmount == savedAmount &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      title,
      targetAmount,
      savedAmount,
      createdAt,
      updatedAt,
    );
  }

  @override
  String toString() {
    return 'Saving(id: $id, title: $title, targetAmount: $targetAmount, savedAmount: $savedAmount)';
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
}
