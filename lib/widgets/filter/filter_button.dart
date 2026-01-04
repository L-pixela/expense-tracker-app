import 'package:flutter/material.dart';

/// Reusable filter button with badge showing active filter count
class FilterButton extends StatelessWidget {
  final VoidCallback onPressed;
  final int activeFilterCount;
  final Color? color;

  const FilterButton({
    super.key,
    required this.onPressed,
    this.activeFilterCount = 0,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        IconButton(
          icon: Icon(
            Icons.filter_list,
            color: color ??
                (activeFilterCount > 0 ? Colors.purple[600] : Colors.grey[600]),
          ),
          onPressed: onPressed,
        ),
        if (activeFilterCount > 0)
          Positioned(
            right: 8,
            top: 8,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.purple[600],
                shape: BoxShape.circle,
              ),
              constraints: const BoxConstraints(
                minWidth: 16,
                minHeight: 16,
              ),
              child: Center(
                child: Text(
                  activeFilterCount.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
