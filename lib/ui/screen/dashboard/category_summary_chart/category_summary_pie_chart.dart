import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:expense_tracking/ui/theme/app_theme.dart';

class CategoryPieChart extends StatelessWidget {
  final Map<String, double> data;

  const CategoryPieChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final appTheme = AppTheme();

    if (data.isEmpty) {
      return SizedBox(
        height: 200,
        child: Center(
          child: Text(
            'No data available',
            style: TextStyle(
              fontSize: appTheme.fontSizeM,
              color: appTheme.textSecondary,
            ),
          ),
        ),
      );
    }

    final total = data.values.fold(0.0, (a, b) => a + b);

    if (total == 0) {
      return SizedBox(
        height: 200,
        child: Center(
          child: Text(
            'No expenses recorded',
            style: TextStyle(
              fontSize: appTheme.fontSizeM,
              color: appTheme.textSecondary,
            ),
          ),
        ),
      );
    }

    final colors = Colors.primaries;

    final sections = data.entries.mapIndexed((index, entry) {
      final percent = (entry.value / total) * 100;
      return PieChartSectionData(
        title: '${percent.toStringAsFixed(1)}%',
        value: entry.value,
        color: colors[index % colors.length],
        radius: 80,
        titleStyle: TextStyle(
          fontSize: appTheme.fontSizeS,
          fontWeight: appTheme.fontWeightBold,
          color: appTheme.textOnPrimary,
        ),
      );
    }).toList();

    return Column(
      children: [
        AspectRatio(
          aspectRatio: 1.3,
          child: PieChart(
            PieChartData(
              sections: sections,
              centerSpaceRadius: 40,
              sectionsSpace: 2,
              borderData: FlBorderData(show: false),
            ),
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeOut,
          ),
        ),
        SizedBox(height: appTheme.spacingM),
        // Legend
        Wrap(
          spacing: appTheme.spacingM,
          runSpacing: appTheme.spacingS,
          children: data.entries.map((entry) {
            final entryIndex = data.keys.toList().indexOf(entry.key);
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: colors[entryIndex % colors.length],
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: appTheme.spacingS),
                Text(
                  entry.key,
                  style: TextStyle(
                    fontSize: appTheme.fontSizeS,
                    color: appTheme.textPrimary,
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ],
    );
  }
}

extension IndexedMap<K, V> on Iterable<K> {
  Iterable<T> mapIndexed<T>(T Function(int index, K item) f) {
    var i = 0;
    return map((item) => f(i++, item));
  }
}
