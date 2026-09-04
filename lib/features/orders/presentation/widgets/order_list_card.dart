import 'package:flutter/material.dart';

import '../../../../shared/theme/app_radii.dart';
import '../../../../shared/theme/app_spacing.dart';
import '../../domain/entities/order.dart';

/// One row on the My Orders list (8.1).
class OrderListCard extends StatelessWidget {
  const OrderListCard({super.key, required this.order, this.onTap});

  final Order order;
  final VoidCallback? onTap;

  static const int _maxThumbs = 3;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final dateLabel = _formatOrderDate(order.createdAt);
    final thumbs = [
      for (final item in order.items)
        if (item.imageUrl.trim().isNotEmpty) item.imageUrl.trim(),
    ];
    final overflow = thumbs.length > _maxThumbs
        ? thumbs.length - _maxThumbs
        : 0;
    final shown = thumbs.take(_maxThumbs).toList();

    final card = Material(
      color: colors.surface,
      elevation: 1,
      shadowColor: colors.shadow.withValues(alpha: 0.12),
      borderRadius: AppRadii.borderMd,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.stackMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        order.orderNumber,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (dateLabel != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          dateLabel,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                _StatusBadge(status: order.status),
              ],
            ),
            if (shown.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.stackMd),
              Row(
                children: [
                  for (var i = 0; i < shown.length; i++) ...[
                    if (i > 0) const SizedBox(width: AppSpacing.stackSm),
                    _Thumb(imageUrl: shown[i]),
                  ],
                  if (overflow > 0) ...[
                    const SizedBox(width: AppSpacing.stackSm),
                    Text(
                      '+$overflow',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ],
              ),
            ],
            const SizedBox(height: AppSpacing.stackMd),
            Text(
              _formatUsdCents(order.totalCents),
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );

    if (onTap == null) return card;

    return InkWell(
      onTap: onTap,
      borderRadius: AppRadii.borderMd,
      child: card,
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.status});

  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final (label, fg, bg) = _colorsFor(status, theme.colorScheme);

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

  static (String, Color, Color) _colorsFor(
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

class _Thumb extends StatelessWidget {
  const _Thumb({required this.imageUrl});

  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ClipRRect(
      borderRadius: AppRadii.borderSm,
      child: ColoredBox(
        color: colors.surfaceContainer,
        child: Image.network(
          imageUrl,
          width: 40,
          height: 40,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => SizedBox(
            width: 40,
            height: 40,
            child: Icon(
              Icons.image_outlined,
              size: 20,
              color: colors.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}

String? _formatOrderDate(DateTime? value) {
  if (value == null) return null;
  final local = value.toLocal();
  final y = local.year.toString().padLeft(4, '0');
  final m = local.month.toString().padLeft(2, '0');
  final d = local.day.toString().padLeft(2, '0');
  return '$y-$m-$d';
}

String _formatUsdCents(int cents) {
  final sign = cents < 0 ? '-' : '';
  final abs = cents.abs();
  return '$sign\$${abs ~/ 100}.${(abs % 100).toString().padLeft(2, '0')}';
}
