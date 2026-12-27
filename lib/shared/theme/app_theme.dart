import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// Shared palette used by both portfolio themes.
class PortfolioColors {
  PortfolioColors._();

  static const accent = Color(0xFFFF6A5A);
  static const darkBackground = Color(0xFF0E0E0D);
  static const darkSurface = Color(0xFF171715);
  static const darkLine = Color(0xFF2A2A27);
  static const darkText = Color(0xFFF4F2EC);

  static Color accentFor(BuildContext context) =>
      Theme.of(context).colorScheme.tertiary;
}

/// Theme definitions shared by the portfolio application.
class PortfolioAppTheme {
  PortfolioAppTheme._();

  static final ThemeData dark = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: PortfolioColors.darkBackground,
    colorScheme: const ColorScheme.dark(
      primary: PortfolioColors.darkBackground,
      secondary: PortfolioColors.darkText,
      surface: PortfolioColors.darkSurface,
      outline: PortfolioColors.darkLine,
      tertiary: PortfolioColors.accent,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: PortfolioColors.darkBackground,
      foregroundColor: PortfolioColors.darkText,
      elevation: 0,
    ),
    textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
    visualDensity: VisualDensity.adaptivePlatformDensity,
  );

  static final ThemeData light = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFF7F6F2),
    colorScheme: const ColorScheme.light(
      primary: Color(0xFFF7F6F2),
      secondary: Color(0xFF171715),
      surface: Colors.white,
      outline: Color(0xFFD7D5CE),
      tertiary: Color(0xFFB83E34),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFF7F6F2),
      foregroundColor: Color(0xFF171715),
      elevation: 0,
    ),
    textTheme: GoogleFonts.interTextTheme(ThemeData.light().textTheme),
    visualDensity: VisualDensity.adaptivePlatformDensity,
  );
}
