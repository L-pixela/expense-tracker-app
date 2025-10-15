import 'dart:ui';

class AppTheme {
  // Color Palette
  // This palette combines warm cream, soft peach, calming sage, and deep purple
  // Perfect for a sophisticated, welcoming app with good contrast
  final Color primaryColor =
      const Color(0xFF280A3E); // Deep purple - primary actions
  final Color secondaryColor =
      const Color(0xFF689B8A); // Sage green - secondary elements
  final Color accentColor =
      const Color(0xFFF9CB99); // Warm peach - highlights & CTAs
  final Color backgroundColor =
      const Color(0xFFF2EDD1); // Cream - main background

  // Contextual variations
  final Color darkColor = const Color(0xFF280A3E); // Deep purple for emphasis
  final Color midColor = const Color(0xFF689B8A); // Sage for balance
  final Color lightColor = const Color(0xFFF9CB99); // Peach for soft accents
  final Color surfaceColor =
      const Color(0xFFFFFFFF); // White for cards/elevated surfaces

  // Text Colors
  final Color textPrimary = const Color(0xFF280A3E); // Deep purple for headings
  final Color textSecondary =
      const Color(0xFF4B4B4B); // Neutral grey for body text
  final Color textOnPrimary =
      const Color(0xFFF2EDD1); // Cream text on purple buttons
  final Color textOnAccent =
      const Color(0xFF280A3E); // Purple text on peach backgrounds

  // Semantic Colors
  final Color successColor =
      const Color(0xFF689B8A); // Sage green for success states
  final Color warningColor = const Color(0xFFF9CB99); // Peach for warnings
  final Color errorColor =
      const Color(0xFFD9534F); // Red for errors (added for completeness)
  final Color infoColor = const Color(0xFF689B8A); // Sage for info states

  // Spacing Scale (in pixels)
  final double spacingXS = 4.0;
  final double spacingS = 8.0;
  final double spacingM = 16.0;
  final double spacingL = 24.0;
  final double spacingXL = 32.0;
  final double spacingXXL = 48.0;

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
  final FontWeight fontWeightSemiBold = FontWeight.w600;
  final FontWeight fontWeightBold = FontWeight.w700;

  // Border Radius
  final double borderRadiusS = 8.0;
  final double borderRadiusM = 12.0;
  final double borderRadiusL = 16.0;
  final double borderRadiusXL = 24.0;

  // Elevation
  final double elevationNone = 0.0;
  final double elevationLow = 2.0;
  final double elevationMedium = 4.0;
  final double elevationHigh = 8.0;

  // Opacity values
  final double opacityDisabled = 0.38;
  final double opacityHover = 0.08;
  final double opacityFocus = 0.12;

  // TextStyles
  TextStyle get headingLarge => TextStyle(
        fontSize: fontSizeXXL,
        fontWeight: fontWeightBold,
        color: textPrimary,
        height: 1.2,
      );

  TextStyle get headingMedium => TextStyle(
        fontSize: fontSizeXL,
        fontWeight: fontWeightBold,
        color: textPrimary,
        height: 1.3,
      );

  TextStyle get headingSmall => TextStyle(
        fontSize: fontSizeL,
        fontWeight: fontWeightSemiBold,
        color: textPrimary,
        height: 1.4,
      );

  TextStyle get bodyLarge => TextStyle(
        fontSize: fontSizeL,
        fontWeight: fontWeightRegular,
        color: textSecondary,
        height: 1.5,
      );

  TextStyle get bodyMedium => TextStyle(
        fontSize: fontSizeM,
        fontWeight: fontWeightRegular,
        color: textSecondary,
        height: 1.5,
      );

  TextStyle get bodySmall => TextStyle(
        fontSize: fontSizeS,
        fontWeight: fontWeightRegular,
        color: textSecondary,
        height: 1.4,
      );

  TextStyle get buttonText => TextStyle(
        fontSize: fontSizeM,
        fontWeight: fontWeightSemiBold,
        color: textOnPrimary,
        letterSpacing: 0.5,
      );

  TextStyle get caption => TextStyle(
        fontSize: fontSizeXS,
        fontWeight: fontWeightRegular,
        color: textSecondary,
        height: 1.3,
      );
}
