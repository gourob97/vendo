import 'package:flutter/material.dart';

/// Primary / secondary / text buttons (UI_SPECS §16.4).
///
/// Styles come from [ThemeData] in `AppTheme` — these wrappers keep call sites
/// consistent (full-width primary, shared labels).
class AppPrimaryButton extends StatelessWidget {
  const AppPrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final child = isLoading
        ? SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: colors.onPrimary,
            ),
          )
        : Text(label);
    // Keep enabled styling while loading; swallow extra taps.
    final VoidCallback? effectivePressed;
    if (isLoading) {
      effectivePressed = () {};
    } else {
      effectivePressed = onPressed;
    }

    if (icon != null && !isLoading) {
      return FilledButton.icon(
        onPressed: effectivePressed,
        icon: Icon(icon),
        label: child,
      );
    }
    return FilledButton(
      onPressed: effectivePressed,
      child: child,
    );
  }
}

class AppSecondaryButton extends StatelessWidget {
  const AppSecondaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final child = Text(label);
    if (icon != null) {
      return OutlinedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon),
        label: child,
      );
    }
    return OutlinedButton(
      onPressed: onPressed,
      child: child,
    );
  }
}

class AppTextActionButton extends StatelessWidget {
  const AppTextActionButton({
    super.key,
    required this.label,
    this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text(label),
    );
  }
}
