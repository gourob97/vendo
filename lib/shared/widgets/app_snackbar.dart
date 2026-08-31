import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_radii.dart';
import '../theme/app_spacing.dart';

/// Floating SnackBar helper (UI_SPECS §16.3).
///
/// Three variants on the same [SnackBar]: success, undo, error.
/// Theme [SnackBarThemeData] is the undo/default; variants override color.
abstract final class AppSnackBar {
  static const Duration _durationSuccess = Duration(seconds: 3);
  static const Duration _durationError = Duration(seconds: 4);
  static const Duration _durationUndo = Duration(seconds: 5);

  static void success(
    BuildContext context, {
    required String message,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    HapticFeedback.lightImpact();
    final scheme = Theme.of(context).colorScheme;
    _present(
      context,
      message: message,
      icon: Icons.check_circle_outline,
      duration: _durationSuccess,
      background: scheme.primary,
      foreground: scheme.onPrimary,
      actionColor: scheme.onPrimaryContainer,
      actionLabel: actionLabel,
      onAction: onAction,
    );
  }

  static void undo(
    BuildContext context, {
    required String message,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    final scheme = Theme.of(context).colorScheme;
    _present(
      context,
      message: message,
      icon: Icons.undo,
      duration: _durationUndo,
      background: scheme.inverseSurface,
      foreground: scheme.onInverseSurface,
      actionColor: scheme.inversePrimary,
      actionLabel: actionLabel,
      onAction: onAction,
    );
  }

  static void error(BuildContext context, {required String message}) {
    final scheme = Theme.of(context).colorScheme;
    _present(
      context,
      message: message,
      icon: Icons.error_outline,
      duration: _durationError,
      background: scheme.error,
      foreground: scheme.onError,
      actionColor: scheme.onError,
    );
  }

  static void _present(
    BuildContext context, {
    required String message,
    required IconData icon,
    required Duration duration,
    required Color background,
    required Color foreground,
    required Color actionColor,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    final messenger = ScaffoldMessenger.of(context);
    final textStyle = Theme.of(
      context,
    ).textTheme.bodyMedium?.copyWith(color: foreground);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        backgroundColor: background,
        content: Row(
          children: [
            Icon(icon, size: 24, color: foreground),
            const SizedBox(width: AppSpacing.stackSm),
            Expanded(child: Text(message, style: textStyle)),
          ],
        ),
        duration: duration,
        // Flutter defaults persist:true when [action] is set, which leaves
        // Undo / View Cart on screen until tapped. Time out instead.
        persist: false,
        behavior: SnackBarBehavior.floating,
        margin: _margin(context),
        shape: RoundedRectangleBorder(borderRadius: AppRadii.borderMd),
        action: actionLabel != null
            ? SnackBarAction(
                label: actionLabel,
                textColor: actionColor,
                onPressed: onAction ?? () {},
              )
            : null,
      ),
    );
  }

  /// 16px inset, plus home-indicator padding. When a tab [NavigationBar] is
  /// an ancestor, sit above it (root [ScaffoldMessenger] ignores inner bars).
  static EdgeInsets _margin(BuildContext context) {
    const side = AppSpacing.marginMobile;
    final viewBottom = MediaQuery.viewPaddingOf(context).bottom;
    final hasNav =
        context.findAncestorWidgetOfExactType<NavigationBar>() != null;
    final navHeight = hasNav
        ? (NavigationBarTheme.of(context).height ?? 80)
        : 0.0;
    return EdgeInsets.fromLTRB(side, side, side, side + viewBottom + navHeight);
  }
}
