import 'package:flutter/material.dart';

import '../theme/app_radii.dart';
import '../theme/app_spacing.dart';

/// Floating SnackBar helper (UI_SPECS §16.3).
///
/// Theme already sets floating + inverseSurface; this standardizes margins
/// and optional actions across features.
abstract final class AppSnackBar {
  static const Duration _durationShort = Duration(seconds: 3);
  static const Duration _durationWithAction = Duration(seconds: 5);

  static void show(
    BuildContext context, {
    required String message,
    String? actionLabel,
    VoidCallback? onAction,
    Duration? duration,
  }) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(message),
        duration:
            duration ??
            (actionLabel != null ? _durationWithAction : _durationShort),
        // Flutter defaults persist:true when [action] is set, which leaves
        // Undo / View Cart on screen until tapped. Time out instead.
        persist: false,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(AppSpacing.marginMobile),
        shape: RoundedRectangleBorder(borderRadius: AppRadii.borderMd),
        action: actionLabel != null
            ? SnackBarAction(label: actionLabel, onPressed: onAction ?? () {})
            : null,
      ),
    );
  }
}
