import 'package:flutter/material.dart';

/// Confirm dialog for sign-out (UI_SPECS §1.6).
///
/// Returns `true` if the user confirms. Uses the dialog navigator — not a
/// GoRouter screen push.
Future<bool> showSignOutConfirmDialog(BuildContext context) async {
  final colors = Theme.of(context).colorScheme;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        title: const Text('Sign out?'),
        content: const Text(
          "You'll need to sign in again to access your orders.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: colors.error,
              foregroundColor: colors.onError,
              minimumSize: const Size(64, 40),
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Sign Out'),
          ),
        ],
      );
    },
  );
  return confirmed ?? false;
}
