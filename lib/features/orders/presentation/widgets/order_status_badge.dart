import 'package:flutter/material.dart';

import '../../../../shared/theme/app_radii.dart';
import '../../domain/entities/order.dart';

/// Color-coded order status chip (list + detail).
///
/// When [pulse] is true (detail after a live status change), scales subtly.
class OrderStatusBadge extends StatefulWidget {
  const OrderStatusBadge({
    super.key,
    required this.status,
    this.pulse = false,
  });

  final OrderStatus status;
  final bool pulse;

  @override
  State<OrderStatusBadge> createState() => _OrderStatusBadgeState();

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
      OrderStatus.unknown => (
        'Unknown',
        colors.onSurfaceVariant,
        colors.surfaceContainerHighest,
      ),
    };
  }
}

class _OrderStatusBadgeState extends State<OrderStatusBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _scale = Tween<double>(begin: 1, end: 1.08).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    if (widget.pulse) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(covariant OrderStatusBadge oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.pulse && !oldWidget.pulse) {
      _controller.repeat(reverse: true);
    } else if (!widget.pulse && oldWidget.pulse) {
      _controller.stop();
      _controller.value = 0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final (label, fg, bg) = OrderStatusBadge.colorsFor(
      widget.status,
      theme.colorScheme,
    );

    return ScaleTransition(
      scale: _scale,
      child: Container(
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
      ),
    );
  }
}
