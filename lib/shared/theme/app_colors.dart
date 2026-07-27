import 'package:flutter/material.dart';

/// Raw color tokens from the Vendo design system (DESIGN.md).
///
/// Think of this like a shared color asset catalog / design tokens file —
/// not a Theme yet, just named constants both light and dark themes use.
abstract final class AppColors {
  // --- Brand / semantic (shared roles) ---
  static const Color primary = Color(0xFF24389C);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFF3F51B5);
  static const Color onPrimaryContainer = Color(0xFFCACFFF);
  static const Color inversePrimary = Color(0xFFBAC3FF);
  static const Color onPrimaryFixed = Color(0xFF00105C);
  static const Color surfaceTint = Color(0xFF4355B9);

  static const Color secondary = Color(0xFF006A60);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color secondaryContainer = Color(0xFF85F6E5);
  static const Color onSecondaryContainer = Color(0xFF007166);
  static const Color secondaryFixedDim = Color(0xFF67D9C9);

  static const Color tertiary = Color(0xFF574000);
  static const Color onTertiary = Color(0xFFFFFFFF);
  static const Color tertiaryContainer = Color(0xFF745600);
  static const Color onTertiaryContainer = Color(0xFFFFCC55);

  static const Color error = Color(0xFFBA1A1A);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF93000A);

  static const Color outline = Color(0xFF757684);
  static const Color outlineVariant = Color(0xFFC5C5D4);

  // --- Light surfaces (DESIGN.md) ---
  static const Color lightBackground = Color(0xFFFAF9F9);
  static const Color lightOnBackground = Color(0xFF1A1C1C);
  static const Color lightSurface = Color(0xFFFAF9F9);
  static const Color lightOnSurface = Color(0xFF1A1C1C);
  static const Color lightOnSurfaceVariant = Color(0xFF454652);
  static const Color lightSurfaceDim = Color(0xFFDADADA);
  static const Color lightSurfaceBright = Color(0xFFFAF9F9);
  static const Color lightSurfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color lightSurfaceContainerLow = Color(0xFFF4F3F3);
  static const Color lightSurfaceContainer = Color(0xFFEFEEED);
  static const Color lightSurfaceContainerHigh = Color(0xFFE9E8E8);
  static const Color lightSurfaceContainerHighest = Color(0xFFE3E2E2);
  static const Color lightInverseSurface = Color(0xFF2F3131);
  static const Color lightInverseOnSurface = Color(0xFFF1F0F0);
  static const Color lightInputBorder = Color(0xFFE0E0E0);

  // --- Dark surfaces (UI_SPECS + Material 3 elevation) ---
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkOnBackground = Color(0xFFE3E2E2);
  static const Color darkSurface = Color(0xFF121212);
  static const Color darkOnSurface = Color(0xFFE3E2E2);
  static const Color darkOnSurfaceVariant = Color(0xFFC5C5D4);
  static const Color darkSurfaceContainerLowest = Color(0xFF0E0E0E);
  static const Color darkSurfaceContainerLow = Color(0xFF1E1E1E);
  static const Color darkSurfaceContainer = Color(0xFF232323);
  static const Color darkSurfaceContainerHigh = Color(0xFF2C2C2C);
  static const Color darkSurfaceContainerHighest = Color(0xFF373737);
  static const Color darkInverseSurface = Color(0xFFE3E2E2);
  static const Color darkInverseOnSurface = Color(0xFF2F3131);

  // --- App-specific accents (not in Material ColorScheme roles) ---
  static const Color offlineBanner = Color(0xFFFFF3E0);
  static const Color offlineBannerForeground = Color(0xFFE65100);
  static const Color cartBadge = Color(0xFFF44336);
  static const Color ratingStar = Color(0xFFFFC107);

  // Status badge backgrounds / foregrounds (light)
  static const Color statusPlacedBg = Color(0xFFE8EAF6);
  static const Color statusPlacedFg = Color(0xFF3949AB);
  static const Color statusShippedBg = Color(0xFFE0F2F1);
  static const Color statusShippedFg = Color(0xFF00695C);
  static const Color statusDeliveredBg = Color(0xFFE8F5E9);
  static const Color statusDeliveredFg = Color(0xFF2E7D32);

  // Status badge backgrounds / foregrounds (dark)
  static const Color statusPlacedBgDark = Color(0xFF1A237E);
  static const Color statusPlacedFgDark = Color(0xFFC5CAE9);
  static const Color statusShippedBgDark = Color(0xFF4E342E);
  static const Color statusShippedFgDark = Color(0xFFFFAB91);
  static const Color statusDeliveredBgDark = Color(0xFF1B5E20);
  static const Color statusDeliveredFgDark = Color(0xFFA5D6A7);
}
