import 'package:material_ui/material_ui.dart';

/// Cheerful, warm, high-contrast playful theme designed for kids under 10.
class AppTheme {
  const AppTheme._();

  static const Color studioBackground = Color(0xFFFFFBF2);
  static const Color cardSurface = Color(0xFFFFFFFF);
  static const Color inkDark = Color(0xFF232533);
  static const Color primaryCoral = Color(0xFFFF5A5F);
  static const Color sunnyYellow = Color(0xFFFFD60A);
  static const Color skyBlue = Color(0xFF2E86FF);
  static const Color berryPurple = Color(0xFF8E24AA);
  static const Color mintGreen = Color(0xFF2ECC40);

  static ThemeData buildTheme() {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: studioBackground,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryCoral,
        primary: primaryCoral,
        secondary: skyBlue,
        tertiary: berryPurple,
        surface: cardSurface,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: studioBackground,
        foregroundColor: inkDark,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: inkDark,
          fontSize: 22,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.2,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          color: inkDark,
          fontWeight: FontWeight.w900,
          letterSpacing: -0.4,
        ),
        titleLarge: TextStyle(
          color: inkDark,
          fontWeight: FontWeight.w800,
        ),
        titleMedium: TextStyle(
          color: inkDark,
          fontWeight: FontWeight.w700,
        ),
        bodyMedium: TextStyle(
          color: Color(0xFF4B4E62),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
