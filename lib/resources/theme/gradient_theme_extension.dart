import 'package:flutter/material.dart';

class GradientThemeExtension extends ThemeExtension<GradientThemeExtension> {
  final LinearGradient primaryGradient;
  final LinearGradient navBarGradient;
  final LinearGradient buttonGradient;

  const GradientThemeExtension({
    required this.primaryGradient,
    required this.navBarGradient,
    required this.buttonGradient,
  });

  @override
  GradientThemeExtension copyWith({
    LinearGradient? primaryGradient,
    LinearGradient? navBarGradient,
    LinearGradient? buttonGradient,
  }) {
    return GradientThemeExtension(
      primaryGradient: primaryGradient ?? this.primaryGradient,
      navBarGradient: navBarGradient ?? this.navBarGradient,
      buttonGradient: buttonGradient ?? this.buttonGradient,
    );
  }

  @override
  GradientThemeExtension lerp(
      covariant ThemeExtension<GradientThemeExtension>? other, double t) {
    if (other is! GradientThemeExtension) return this;
    return this;
  }
}
