
import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF0057FF);
  static const secondary = Color(0xFF00C6AE);
  static const accent = Color(0xFFFFB300);

  static const bg = Color(0xFFF4F6FA);

  static const success = Color(0xFF22C55E);
  static const warning = Color(0xFFF97316);
  static const danger  = Color(0xFFEF4444);
  static const info    = Color(0xFF38BDF8);

  static const ink = Color(0xFF0B1220);
}

class AppRadii {
  static const double card = 16;
  static const double pill = 999;
  static const BorderRadius cardRadius = BorderRadius.all(Radius.circular(card));
}

class AppTheme {
  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      tertiary: AppColors.accent,
      surface: Colors.white,
      background: AppColors.bg,
      brightness: Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.bg,
      splashFactory: InkSparkle.splashFactory,

      appBarTheme: AppBarTheme(
        elevation: 0,
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        centerTitle: true,
      ),

      cardTheme: CardThemeData(
        elevation: 2.5,
        shape: RoundedRectangleBorder(borderRadius: AppRadii.cardRadius),
        margin: EdgeInsets.zero,
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),

      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surface,
        elevation: 0,
        height: 72,
        indicatorColor: scheme.secondary.withOpacity(0.16),
        labelTextStyle: MaterialStatePropertyAll(
          TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: scheme.onSurface),
        ),
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          padding: const MaterialStatePropertyAll(EdgeInsets.symmetric(horizontal: 18, vertical: 14)),
          shape: MaterialStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ButtonStyle(
          padding: const MaterialStatePropertyAll(EdgeInsets.symmetric(horizontal: 18, vertical: 14)),
          shape: MaterialStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
        ),
      ),
    );
  }
}
