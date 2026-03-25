import 'dart:ui';

import 'package:flutter/material.dart';

@immutable
class AppRadius extends ThemeExtension<AppRadius> {
  const AppRadius({
    required this.medium,
    required this.large,
    required this.xLarge,
    required this.pill,
  });

  final double medium;
  final double large;
  final double xLarge;
  final double pill;

  @override
  ThemeExtension<AppRadius> copyWith({
    double? medium,
    double? large,
    double? xLarge,
    double? pill,
  }) {
    return AppRadius(
      medium: medium ?? this.medium,
      large: large ?? this.large,
      xLarge: xLarge ?? this.xLarge,
      pill: pill ?? this.pill,
    );
  }

  @override
  ThemeExtension<AppRadius> lerp(
    covariant ThemeExtension<AppRadius>? other,
    double t,
  ) {
    if (other is! AppRadius) {
      return this;
    }

    return AppRadius(
      medium: lerpDouble(medium, other.medium, t)!,
      large: lerpDouble(large, other.large, t)!,
      xLarge: lerpDouble(xLarge, other.xLarge, t)!,
      pill: lerpDouble(pill, other.pill, t)!,
    );
  }
}
