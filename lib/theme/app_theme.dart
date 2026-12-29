import 'package:material_ui/material_ui.dart';

import 'app_color.dart';

ThemeData getApplicationThemeData() {
  final radius = BorderRadius.circular(16);

  return ThemeData(
    fontFamily: 'Nunito',
    scaffoldBackgroundColor: AppColor.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColor.primary,
      primary: AppColor.primary,
      secondary: AppColor.yellow,
      error: AppColor.coral,
      surface: AppColor.background,
      onSurface: AppColor.ink,
    ),

    // Fredoka for headings, Nunito for everything else.
    // letterSpacing and height replace the Material defaults to match Figma.
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontFamily: 'Fredoka',
        fontSize: 34,
        fontWeight: FontWeight.w700,
        letterSpacing: 0,
        height: 1.21,
        color: AppColor.ink,
      ),
      headlineMedium: TextStyle(
        fontFamily: 'Fredoka',
        fontSize: 30,
        fontWeight: FontWeight.w700,
        letterSpacing: 0,
        height: 1.21,
        color: AppColor.ink,
      ),
      titleLarge: TextStyle(
        fontFamily: 'Fredoka',
        fontSize: 22,
        fontWeight: FontWeight.w700,
        letterSpacing: 0,
        height: 1.21,
        color: AppColor.ink,
      ),
      titleMedium: TextStyle(
        fontFamily: 'Fredoka',
        fontSize: 20,
        fontWeight: FontWeight.w700,
        letterSpacing: 0,
        height: 1.21,
        color: AppColor.ink,
      ),
      titleSmall: TextStyle(
        fontFamily: 'Fredoka',
        fontSize: 16,
        fontWeight: FontWeight.w700,
        letterSpacing: 0,
        height: 1.21,
        color: AppColor.ink,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: 0,
        height: 1.36,
        color: AppColor.inkSoft,
      ),
      bodyMedium: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        letterSpacing: 0,
        height: 1.36,
        color: AppColor.inkSoft,
      ),
      bodySmall: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w700,
        letterSpacing: 0,
        height: 1.36,
        color: AppColor.muted,
      ),
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w800,
        letterSpacing: 0,
        height: 1.36,
        color: AppColor.inkSoft,
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColor.primary,
        textStyle: const TextStyle(
          fontFamily: 'Nunito',
          fontSize: 15,
          fontWeight: FontWeight.w800,
        ),
      ),
    ),

    inputDecorationTheme: InputDecorationThemeData(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.all(16),
      hintStyle: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: AppColor.muted,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: const BorderSide(color: AppColor.borderDark, width: 2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: const BorderSide(color: AppColor.primary, width: 2),
      ),
    ),
  );
}
