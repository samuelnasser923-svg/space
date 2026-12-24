import 'package:flutter/material.dart';

/// Colors defined by the Space design system.
abstract final class AppColors {
  static const Color black = Color(0xFF0E0E0E);
  static const Color white = Color(0xFFFFFFFF);
  static const Color red = Color(0xFFEE403D);
}

/// Text styles used across the three screens.
abstract final class AppTextStyles {
  static const String inter = 'Inter';
  static const String spaceGrotesk = 'SpaceGrotesk';

  /// Login page title: Inter Black 48, natural line pitch 58.
  static const TextStyle loginTitle = TextStyle(
    fontFamily: inter,
    fontWeight: FontWeight.w900,
    fontSize: 48,
    height: 58 / 48,
    color: AppColors.white,
  );

  /// Elevated button label: Inter SemiBold 20, line height 24.
  static const TextStyle buttonLabel = TextStyle(
    fontFamily: inter,
    fontWeight: FontWeight.w600,
    fontSize: 20,
    height: 24 / 20,
    color: AppColors.white,
  );

  /// Titles: Space Grotesk Bold 24, line height 36, letter spacing -3%.
  static const TextStyle title = TextStyle(
    fontFamily: spaceGrotesk,
    fontWeight: FontWeight.w700,
    fontSize: 24,
    height: 36 / 24,
    letterSpacing: -0.72,
    color: AppColors.white,
  );

  /// Planet facts: Space Grotesk Bold 16, line height 36, letter spacing -3%.
  static const TextStyle stat = TextStyle(
    fontFamily: spaceGrotesk,
    fontWeight: FontWeight.w700,
    fontSize: 16,
    height: 36 / 16,
    letterSpacing: -0.48,
    color: AppColors.white,
  );

  /// Body copy: Space Grotesk Light 16, line height 22.
  static const TextStyle body = TextStyle(
    fontFamily: spaceGrotesk,
    fontWeight: FontWeight.w300,
    fontSize: 16,
    height: 22 / 16,
    letterSpacing: 0,
    color: AppColors.white,
  );
}
