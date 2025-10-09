import 'dart:ui';

class AppTheme {
  // Color Palette
  final Color primaryColor = const Color(0xFF18230F); // Deep forest green
  final Color darkColor = const Color(0xFF27391C); // Muted dark green
  final Color midColor = const Color(0xFF255F38); // Leafy green
  final Color lightColor = const Color(0xFF1F7D53); // Vibrant jade green

  // Background & Surface
  final Color backgroundColor =
      const Color(0xFFF5F5F5); // Light grey background
  final Color surfaceColor = const Color(0xFFFFFFFF); // Card/Surface white

  // Text Colors
  final Color textPrimary =
      const Color(0xFF18230F); // Same as primary for strong emphasis
  final Color textSecondary =
      const Color(0xFF4B4B4B); // Neutral dark grey for body
  final Color textOnPrimary =
      const Color(0xFFFFFFFF); // White text on green buttons

  // Spacing Scale (in pixels)
  final double spacingXS = 4.0;
  final double spacingS = 8.0;
  final double spacingM = 16.0;
  final double spacingL = 24.0;
  final double spacingXL = 32.0;

  // Font Sizes
  final double fontSizeXS = 10.0;
  final double fontSizeS = 12.0;
  final double fontSizeM = 14.0;
  final double fontSizeL = 18.0;
  final double fontSizeXL = 24.0;
  final double fontSizeXXL = 32.0;

  // Font Weights
  final FontWeight fontWeightRegular = FontWeight.w400;
  final FontWeight fontWeightMedium = FontWeight.w500;
  final FontWeight fontWeightBold = FontWeight.w700;

  // Border Radius
  final double borderRadius = 12.0;

  // Elevation
  final double elevationLow = 2.0;
  final double elevationHigh = 6.0;

  // TextStyle
  TextStyle get headingTextStyle => TextStyle(
        fontSize: fontSizeL,
        fontWeight: fontWeightBold,
        color: textPrimary,
      );
}
