import 'package:flutter/material.dart';

/// Payment / order-write failure (UI_SPECS 7.7).
///
/// Returns `true` for Try Again, `false` for Back to Cart.
Future<bool> showCheckoutErrorDialog(BuildContext context) async {
  final colors = Theme.of(context).colorScheme;
  final retry = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) {
      return AlertDialog(
        icon: Icon(Icons.error_outline, color: colors.error, size: 40),
        title: const Text('Payment failed'),
        content: const Text(
          'Something went wrong. Your cart is saved — please try again.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Back to Cart'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Try Again'),
          ),
        ],
      );
    },
  );
  return retry ?? false;
}
