import 'package:flutter/material.dart';

abstract final class AppColors {
  // ── Primary Brand ──
  static const primary = Color(0xFF0066FF);
  static const primaryLight = Color(0xFF3D8BFF);
  static const primaryDark = Color(0xFF0052CC);
  static const primarySurface = Color(0xFFEBF2FF);

  // ── Accent ──
  static const accent = Color(0xFF00D4AA);
  static const accentLight = Color(0xFF4DE8C8);
  static const accentSurface = Color(0xFFE6FBF5);

  // ── Semantic ──
  static const success = Color(0xFF00C566);
  static const successLight = Color(0xFF66E09E);
  static const successSurface = Color(0xFFE6F9EE);

  static const warning = Color(0xFFFF9F0A);
  static const warningLight = Color(0xFFFFBF4D);
  static const warningSurface = Color(0xFFFFF5E6);

  static const error = Color(0xFFFF3B5C);
  static const errorLight = Color(0xFFFF7A8F);
  static const errorSurface = Color(0xFFFFEBEE);

  static const info = Color(0xFF5B7FFF);
  static const infoLight = Color(0xFF8DA4FF);
  static const infoSurface = Color(0xFFEEF1FF);

  // ── Light Mode ──
  static const backgroundLight = Color(0xFFF5F6FA);
  static const surfaceLight = Color(0xFFFFFFFF);
  static const surfaceElevatedLight = Color(0xFFFFFFFF);
  static const surfaceSecondaryLight = Color(0xFFF0F1F5);
  static const borderLight = Color(0xFFE5E7EB);
  static const borderSubtleLight = Color(0xFFF0F1F5);
  static const dividerLight = Color(0xFFF0F1F5);

  static const textPrimaryLight = Color(0xFF111827);
  static const textSecondaryLight = Color(0xFF6B7280);
  static const textTertiaryLight = Color(0xFF9CA3AF);
  static const textInverseLight = Color(0xFFFFFFFF);

  // ── Dark Mode ──
  static const backgroundDark = Color(0xFF0B0E11);
  static const surfaceDark = Color(0xFF12161C);
  static const surfaceElevatedDark = Color(0xFF1A1F28);
  static const surfaceSecondaryDark = Color(0xFF222832);
  static const glassDark = Color(0x18FFFFFF);
  static const borderDark = Color(0xFF2D3340);
  static const borderSubtleDark = Color(0xFF1A1F28);
  static const dividerDark = Color(0xFF2D3340);

  static const textPrimaryDark = Color(0xFFF9FAFB);
  static const textSecondaryDark = Color(0xFF9CA3AF);
  static const textTertiaryDark = Color(0xFF6B7280);
  static const textInverseDark = Color(0xFF111827);

  // ── Glass ──
  static const glassLight = Color(0x0AFFFFFF);
  static const glassWhite = Color(0x18FFFFFF);

  // ── Gradient presets ──
  static const gradientStart = Color(0xFF0066FF);
  static const gradientEnd = Color(0xFF00D4AA);

  static const gradientDark = Color(0xFF1A1F28);
  static const gradientDarkEnd = Color(0xFF12161C);

  static const gradientCard = Color(0xFF162236);
  static const gradientCardEnd = Color(0xFF0F1923);

  // ── Category ──
  static const categoryStreaming = Color(0xFFE040FB);
  static const categorySoftware = Color(0xFF5B7FFF);
  static const categoryFitness = Color(0xFF00C566);
  static const categoryFood = Color(0xFFFF9F0A);
  static const categoryOther = Color(0xFF9CA3AF);
}
