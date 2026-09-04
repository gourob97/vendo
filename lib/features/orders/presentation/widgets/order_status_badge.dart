import 'package:flutter/material.dart';

import '../../../../shared/theme/app_radii.dart';
import '../../domain/entities/order.dart';

/// Color-coded order status chip (list + detail).
class OrderStatusBadge extends StatelessWidget {
  const OrderStatusBadge({super.key, required this.status});

  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final (label, fg, bg) = colorsFor(status, theme.colorScheme);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: AppRadii.borderFull,
      ),
      child: Text(
        label,
        style: theme.textTheme.labelMedium?.copyWith(
          color: fg,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  static (String, Color, Color) colorsFor(
    OrderStatus status,
    ColorScheme colors,
  ) {
    return switch (status) {
      OrderStatus.placed => (
        'Placed',
        colors.primary,
        colors.primary.withValues(alpha: 0.12),
      ),
      OrderStatus.confirmed => (
        'Confirmed',
        colors.tertiary,
        colors.tertiary.withValues(alpha: 0.12),
      ),
      OrderStatus.shipped => (
        'Shipped',
        const Color(0xFF7C3AED),
        const Color(0xFF7C3AED).withValues(alpha: 0.12),
      ),
      OrderStatus.delivered => (
        'Delivered',
        const Color(0xFF15803D),
        const Color(0xFF15803D).withValues(alpha: 0.12),
      ),
    };
  }
}
