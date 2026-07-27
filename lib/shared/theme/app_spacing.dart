/// Spacing tokens from DESIGN.md (8px base rhythm).
///
/// Use these instead of magic numbers so screens stay consistent —
/// similar to a spacing scale in a design system / Compose Dimens.
abstract final class AppSpacing {
  static const double stackSm = 8;
  static const double stackMd = 16;
  static const double stackLg = 24;

  static const double marginMobile = 16;
  static const double gutterMobile = 12;

  /// Minimum interactive hit target (Material / Apple HIG).
  static const double minTouchTarget = 48;
}
