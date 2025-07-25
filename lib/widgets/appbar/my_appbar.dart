import 'package:flutter/material.dart';
import 'package:expense_tracking/ui/theme/app_theme.dart';

class MyAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  const MyAppbar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final appTheme = AppTheme();

    return AppBar(
      title: Text(
        title,
        style: TextStyle(
          color: appTheme.textPrimary,
          fontSize: appTheme.fontSizeXL,
          fontWeight: appTheme.fontWeightBold,
        ),
      ),
      backgroundColor: appTheme.surfaceColor,
      elevation: appTheme.elevationLow,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
