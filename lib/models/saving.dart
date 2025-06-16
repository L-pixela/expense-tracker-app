class Saving {
  final String id;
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
}
