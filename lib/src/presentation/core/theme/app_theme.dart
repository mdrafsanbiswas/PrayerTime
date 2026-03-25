import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_radius.dart';
import 'app_spacing.dart';

final class AppTheme {
  const AppTheme._();

  static ThemeData light() {
    const colors = AppColors(
      background: Color(0xFFF7F1E5),
      surface: Colors.white,
      primary: Color(0xFF184E4A),
      secondary: Color(0xFF2F7A68),
      textPrimary: Color(0xFF163D38),
      textMuted: Color(0xFF5E746E),
      border: Color(0xFFE2E8E1),
    );

    const spacing = AppSpacing(
      p8: 8,
      p12: 12,
      p16: 16,
      p20: 20,
      p24: 24,
      p28: 28,
    );

    const radius = AppRadius(medium: 16, large: 24, xLarge: 28, pill: 999);

    final base = ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: colors.secondary,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: colors.background,
      useMaterial3: true,
    );

    return base.copyWith(
      textTheme: base.textTheme.apply(
        bodyColor: colors.textPrimary,
        displayColor: colors.textPrimary,
      ),
      cardColor: colors.surface,
      extensions: const [colors, spacing, radius],
    );
  }
}
