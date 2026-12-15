import 'package:flutter/material.dart';

/// Färgpalett från webbplatsens designsystem (tailwind.config.ts).
abstract final class AppColors {
  static const midnightRoyalBlue = Color(0xFF07142B);
  static const richNavy = Color(0xFF0B1B3D);
  static const darkSlateBlue = Color(0xFF0A1224);
  static const antiqueGold = Color(0xFFD4AF37);
  static const luminousGold = Color(0xFFF2C94C);
  static const telemetryCyan = Color(0xFF22D3EE);
  static const ivoryWhite = Color(0xFFF8FAFC);
  static const warmSand = Color(0xFFE2D4A8);
  static const outline = Color(0xFF3B4760);
  static const surfaceContainerHigh = Color(0xFF212F52);
  static const error = Color(0xFFFF5449);

  static const surface = midnightRoyalBlue;
  static const onSurface = ivoryWhite;
  static const onSurfaceVariant = warmSand;
  static const primary = antiqueGold;
  static const onPrimary = midnightRoyalBlue;
}
