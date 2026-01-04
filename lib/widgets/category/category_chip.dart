import 'package:flutter/material.dart';
import 'package:expense_tracking/models/category.dart';
import 'package:expense_tracking/utils/category_helper.dart';

/// Widget to display a category with its icon and color
class CategoryChip extends StatelessWidget {
  final Category category;
  final VoidCallback? onTap;
  final bool showName;

  const CategoryChip({
    super.key,
    required this.category,
    this.onTap,
    this.showName = true,
  });

  @override
  Widget build(BuildContext context) {
    final color = CategoryHelper.intToColor(category.color) ?? Colors.grey;
    final icon = CategoryHelper.stringToIcon(category.icon) ??
        CategoryHelper.getDefaultIcon();

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 20,
              color: color,
            ),
            if (showName) ...[
              const SizedBox(width: 8),
              Text(
                category.name,
                style: TextStyle(
                  color: color.withOpacity(0.9),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Widget for category icon with background
class CategoryIcon extends StatelessWidget {
  final Category category;
  final double size;

  const CategoryIcon({
    super.key,
    required this.category,
    this.size = 40,
  });

  @override
  Widget build(BuildContext context) {
    final color = CategoryHelper.intToColor(category.color) ?? Colors.grey;
    final icon = CategoryHelper.stringToIcon(category.icon) ??
        CategoryHelper.getDefaultIcon();

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        shape: BoxShape.circle,
        border: Border.all(color: color.withOpacity(0.3), width: 2),
      ),
      child: Icon(
        icon,
        size: size * 0.5,
        color: color,
      ),
    );
  }
}

/// Example usage widget showing how to use the enhanced category
class CategoryExampleWidget extends StatelessWidget {
  const CategoryExampleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // Example category with color and icon
    final foodCategory = Category(
      id: 1,
      name: 'Food & Dining',
      color: CategoryHelper.categoryColors['orange'], // Store as int
      icon: CategoryHelper.iconToString(Icons.restaurant), // Store as string
      createdAt: DateTime.now(),
    );

    return Column(
      children: [
        // Display category chip
        CategoryChip(category: foodCategory),
        const SizedBox(height: 16),

        // Display category icon
        CategoryIcon(category: foodCategory, size: 60),
        const SizedBox(height: 16),

        // Display category in a list tile
        ListTile(
          leading: CategoryIcon(category: foodCategory, size: 50),
          title: Text(foodCategory.name),
          subtitle: const Text('Tap to view details'),
          trailing: CategoryChip(
            category: foodCategory,
            showName: false,
          ),
        ),
      ],
    );
  }
}
