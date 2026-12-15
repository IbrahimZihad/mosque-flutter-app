import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppFonts {
  static const sans = 'PlusJakartaSans';
  static const mono = 'JetBrainsMono';
  static const arabic = 'Amiri';
}

abstract final class AppTheme {
  static ThemeData dark() {
    const scheme = ColorScheme.dark(
      primary: AppColors.antiqueGold,
      onPrimary: AppColors.midnightRoyalBlue,
      primaryContainer: Color(0xFF3C2F00),
      onPrimaryContainer: Color(0xFFFFEFCC),
      secondary: AppColors.richNavy,
      onSecondary: AppColors.ivoryWhite,
      secondaryContainer: AppColors.surfaceContainerHigh,
      onSecondaryContainer: Color(0xFFDAE2FF),
      tertiary: AppColors.telemetryCyan,
      onTertiary: AppColors.midnightRoyalBlue,
      error: AppColors.error,
      onError: AppColors.midnightRoyalBlue,
      surface: AppColors.midnightRoyalBlue,
      onSurface: AppColors.ivoryWhite,
      onSurfaceVariant: AppColors.warmSand,
      outline: AppColors.outline,
      outlineVariant: Color(0xFF2A3550),
      shadow: Colors.black,
    );

    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: Colors.transparent,
      fontFamily: AppFonts.sans,
      splashFactory: InkSparkle.splashFactory,
    );

    final textTheme = base.textTheme
        .apply(
          fontFamily: AppFonts.sans,
          bodyColor: AppColors.ivoryWhite,
          displayColor: AppColors.ivoryWhite,
        )
        .copyWith(
          displayLarge: const TextStyle(
            fontFamily: AppFonts.mono,
            fontSize: 56,
            height: 1.1,
            fontWeight: FontWeight.w700,
            letterSpacing: -1,
            color: AppColors.luminousGold,
          ),
          displayMedium: const TextStyle(
            fontFamily: AppFonts.mono,
            fontSize: 40,
            height: 1.15,
            fontWeight: FontWeight.w700,
            color: AppColors.luminousGold,
          ),
          displaySmall: const TextStyle(
            fontFamily: AppFonts.mono,
            fontSize: 32,
            height: 1.2,
            fontWeight: FontWeight.w700,
            color: AppColors.luminousGold,
          ),
          headlineLarge: const TextStyle(
            fontSize: 34,
            height: 1.2,
            fontWeight: FontWeight.w700,
            color: AppColors.ivoryWhite,
          ),
          headlineMedium: const TextStyle(
            fontSize: 26,
            height: 1.25,
            fontWeight: FontWeight.w700,
            color: AppColors.ivoryWhite,
          ),
          headlineSmall: const TextStyle(
            fontSize: 21,
            height: 1.3,
            fontWeight: FontWeight.w600,
            color: AppColors.ivoryWhite,
          ),
          titleLarge: const TextStyle(
            fontSize: 18,
            height: 1.4,
            fontWeight: FontWeight.w600,
            color: AppColors.ivoryWhite,
          ),
          titleMedium: const TextStyle(
            fontSize: 16,
            height: 1.45,
            fontWeight: FontWeight.w600,
            color: AppColors.ivoryWhite,
          ),
          bodyLarge: const TextStyle(
            fontSize: 16,
            height: 1.6,
            color: AppColors.ivoryWhite,
          ),
          bodyMedium: const TextStyle(
            fontSize: 14,
            height: 1.6,
            color: AppColors.warmSand,
          ),
          bodySmall: const TextStyle(
            fontSize: 12,
            height: 1.5,
            color: AppColors.warmSand,
          ),
          labelLarge: const TextStyle(
            fontSize: 14,
            height: 1.4,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.25,
          ),
          labelMedium: const TextStyle(
            fontSize: 12,
            height: 1.3,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.6,
            color: AppColors.warmSand,
          ),
          labelSmall: const TextStyle(
            fontSize: 11,
            height: 1.4,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.5,
            color: AppColors.warmSand,
          ),
        );

    return base.copyWith(
      textTheme: textTheme,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        foregroundColor: AppColors.ivoryWhite,
        centerTitle: false,
      ),
      dividerTheme: const DividerThemeData(
        color: Color(0x33D4AF37),
        thickness: 1,
        space: 1,
      ),
      cardTheme: CardTheme(
        color: AppColors.midnightRoyalBlue.withValues(alpha: 0.55),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: AppColors.antiqueGold.withValues(alpha: 0.35)),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.darkSlateBlue.withValues(alpha: 0.96),
        indicatorColor: AppColors.antiqueGold.withValues(alpha: 0.18),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        height: 68,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontFamily: AppFonts.sans,
            fontSize: 11,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
            color: selected ? AppColors.luminousGold : AppColors.warmSand,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? AppColors.luminousGold : AppColors.warmSand,
            size: 23,
          );
        }),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: Colors.transparent,
        indicatorColor: AppColors.antiqueGold.withValues(alpha: 0.18),
        selectedIconTheme: const IconThemeData(
          color: AppColors.luminousGold,
          size: 24,
        ),
        unselectedIconTheme: const IconThemeData(
          color: AppColors.warmSand,
          size: 23,
        ),
        selectedLabelTextStyle: const TextStyle(
          fontFamily: AppFonts.sans,
          color: AppColors.luminousGold,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
        unselectedLabelTextStyle: const TextStyle(
          fontFamily: AppFonts.sans,
          color: AppColors.warmSand,
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
        useIndicator: true,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.darkSlateBlue.withValues(alpha: 0.7),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        hintStyle: const TextStyle(color: Color(0xB3E2D4A8), fontSize: 14),
        labelStyle: const TextStyle(color: AppColors.warmSand),
        floatingLabelStyle: const TextStyle(color: AppColors.luminousGold),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: AppColors.antiqueGold.withValues(alpha: 0.28),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: AppColors.antiqueGold.withValues(alpha: 0.28),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.antiqueGold, width: 1.4),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.error, width: 1.4),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.antiqueGold,
          foregroundColor: AppColors.midnightRoyalBlue,
          minimumSize: const Size(0, 46),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: const TextStyle(
            fontFamily: AppFonts.sans,
            fontWeight: FontWeight.w700,
            fontSize: 14,
            letterSpacing: 0.2,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.ivoryWhite,
          minimumSize: const Size(0, 44),
          padding: const EdgeInsets.symmetric(horizontal: 18),
          side: BorderSide(
            color: AppColors.antiqueGold.withValues(alpha: 0.4),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: const TextStyle(
            fontFamily: AppFonts.sans,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.luminousGold,
          textStyle: const TextStyle(
            fontFamily: AppFonts.sans,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.midnightRoyalBlue;
          }
          return AppColors.warmSand;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.antiqueGold;
          }
          return AppColors.outline;
        }),
        trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.midnightRoyalBlue.withValues(alpha: 0.6),
        selectedColor: AppColors.antiqueGold.withValues(alpha: 0.2),
        side: BorderSide(color: AppColors.antiqueGold.withValues(alpha: 0.35)),
        labelStyle: const TextStyle(
          color: AppColors.ivoryWhite,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(999),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.richNavy,
        contentTextStyle: const TextStyle(color: AppColors.ivoryWhite),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: AppColors.antiqueGold.withValues(alpha: 0.4)),
        ),
      ),
      dialogTheme: DialogTheme(
        backgroundColor: AppColors.richNavy,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: AppColors.antiqueGold.withValues(alpha: 0.4)),
        ),
      ),
      drawerTheme: const DrawerThemeData(
        backgroundColor: AppColors.darkSlateBlue,
        surfaceTintColor: Colors.transparent,
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.luminousGold,
        linearTrackColor: Color(0x33212F52),
      ),
    );
  }
}
