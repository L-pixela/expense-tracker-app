import 'package:flutter/material.dart';

/// Helper class for predefined category colors and icons
class CategoryHelper {
  // Predefined category colors (Material Design colors)
  static const Map<String, int> categoryColors = {
    'red': 0xFFF44336,
    'pink': 0xFFE91E63,
    'purple': 0xFF9C27B0,
    'deepPurple': 0xFF673AB7,
    'indigo': 0xFF3F51B5,
    'blue': 0xFF2196F3,
    'lightBlue': 0xFF03A9F4,
    'cyan': 0xFF00BCD4,
    'teal': 0xFF009688,
    'green': 0xFF4CAF50,
    'lightGreen': 0xFF8BC34A,
    'lime': 0xFFCDDC39,
    'yellow': 0xFFFFEB3B,
    'amber': 0xFFFFC107,
    'orange': 0xFFFF9800,
    'deepOrange': 0xFFFF5722,
    'brown': 0xFF795548,
    'grey': 0xFF9E9E9E,
    'blueGrey': 0xFF607D8B,
  };

  // Predefined icons for common expense categories
  static const Map<String, IconData> expenseIcons = {
    'food': Icons.restaurant,
    'transport': Icons.directions_car,
    'shopping': Icons.shopping_cart,
    'entertainment': Icons.movie,
    'health': Icons.local_hospital,
    'education': Icons.school,
    'bills': Icons.receipt_long,
    'rent': Icons.home,
    'travel': Icons.flight,
    'groceries': Icons.local_grocery_store,
    'sports': Icons.sports_soccer,
    'clothing': Icons.checkroom,
    'beauty': Icons.face,
    'pets': Icons.pets,
    'gifts': Icons.card_giftcard,
    'insurance': Icons.shield,
    'phone': Icons.phone_android,
    'internet': Icons.wifi,
    'utilities': Icons.lightbulb,
    'savings': Icons.savings,
    'investment': Icons.trending_up,
    'other': Icons.more_horiz,
  };

  /// Convert IconData to storable string (codePoint)
  static String iconToString(IconData icon) {
    return icon.codePoint.toString();
  }

  /// Convert stored string back to IconData
  static IconData? stringToIcon(String? iconString) {
    if (iconString == null || iconString.isEmpty) return null;
    try {
      final codePoint = int.parse(iconString);
      return IconData(codePoint, fontFamily: 'MaterialIcons');
    } catch (e) {
      return null;
    }
  }

  /// Get Color from stored int value
  static Color? intToColor(int? colorValue) {
    if (colorValue == null) return null;
    return Color(colorValue);
  }

  /// Convert Color to storable int
  static int colorToInt(Color color) {
    return color.value;
  }

  /// Get a random color from the predefined list
  static int getRandomColor() {
    final colors = categoryColors.values.toList();
    colors.shuffle();
    return colors.first;
  }

  /// Get default icon
  static IconData getDefaultIcon() {
    return Icons.category;
  }

  /// Create a list of color options for UI
  static List<ColorOption> getColorOptions() {
    return categoryColors.entries.map((entry) {
      return ColorOption(
        name: entry.key,
        value: entry.value,
        color: Color(entry.value),
      );
    }).toList();
  }

  /// Create a list of icon options for UI
  static List<IconOption> getIconOptions() {
    return expenseIcons.entries.map((entry) {
      return IconOption(
        name: entry.key,
        icon: entry.value,
      );
    }).toList();
  }
}

/// Color option for UI selection
class ColorOption {
  final String name;
  final int value;
  final Color color;

  ColorOption({
    required this.name,
    required this.value,
    required this.color,
  });
}

/// Icon option for UI selection
class IconOption {
  final String name;
  final IconData icon;

  IconOption({
    required this.name,
    required this.icon,
  });
}
