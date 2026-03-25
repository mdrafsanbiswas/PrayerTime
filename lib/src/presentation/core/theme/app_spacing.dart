import 'dart:ui';

import 'package:flutter/material.dart';

@immutable
class AppSpacing extends ThemeExtension<AppSpacing> {
  const AppSpacing({
    required this.p8,
    required this.p12,
    required this.p16,
    required this.p20,
    required this.p24,
    required this.p28,
  });

  final double p8;
  final double p12;
  final double p16;
  final double p20;
  final double p24;
  final double p28;

  @override
  ThemeExtension<AppSpacing> copyWith({
    double? p8,
    double? p12,
    double? p16,
    double? p20,
    double? p24,
    double? p28,
  }) {
    return AppSpacing(
      p8: p8 ?? this.p8,
      p12: p12 ?? this.p12,
      p16: p16 ?? this.p16,
      p20: p20 ?? this.p20,
      p24: p24 ?? this.p24,
      p28: p28 ?? this.p28,
    );
  }

  @override
  ThemeExtension<AppSpacing> lerp(
    covariant ThemeExtension<AppSpacing>? other,
    double t,
  ) {
    if (other is! AppSpacing) {
      return this;
    }

    return AppSpacing(
      p8: lerpDouble(p8, other.p8, t)!,
      p12: lerpDouble(p12, other.p12, t)!,
      p16: lerpDouble(p16, other.p16, t)!,
      p20: lerpDouble(p20, other.p20, t)!,
      p24: lerpDouble(p24, other.p24, t)!,
      p28: lerpDouble(p28, other.p28, t)!,
    );
  }
}
