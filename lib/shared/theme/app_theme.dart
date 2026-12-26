import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

/// Theme definitions shared by the portfolio application.
class PortfolioAppTheme {
  PortfolioAppTheme._();

  static final ThemeData dark = ThemeData(
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.black,
      titleTextStyle: GoogleFonts.montserrat().copyWith(color: Colors.white),
      foregroundColor: Colors.white,
    ),
    colorScheme: ColorScheme.fromSwatch().copyWith(
      primary: Colors.black,
      secondary: Colors.white,
    ),
    textTheme: TextTheme(bodyLarge: GoogleFonts.montserrat()),
    visualDensity: VisualDensity.adaptivePlatformDensity,
  );

  static final ThemeData light = ThemeData(
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.white,
      titleTextStyle: GoogleFonts.montserrat().copyWith(color: Colors.black),
      foregroundColor: Colors.black,
    ),
    colorScheme: ColorScheme.fromSwatch().copyWith(
      primary: Colors.white,
      secondary: Colors.black,
    ),
    textTheme: TextTheme(bodyLarge: GoogleFonts.openSans()),
    visualDensity: VisualDensity.adaptivePlatformDensity,
  );
}
