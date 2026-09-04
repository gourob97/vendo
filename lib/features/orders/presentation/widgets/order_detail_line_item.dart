import 'package:flutter/material.dart';

import '../../../../shared/theme/app_radii.dart';
import '../../../../shared/theme/app_spacing.dart';
import '../../domain/entities/order.dart';

/// One line item on order detail (8.2).
class OrderDetailLineItem extends StatelessWidget {
  const OrderDetailLineItem({super.key, required this.line});

  final OrderLine line;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final variant = [
      if (line.color != null && line.color!.trim().isNotEmpty) line.color!.trim(),
      if (line.size != null && line.size!.trim().isNotEmpty) line.size!.trim(),
    ].join(' · ');

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.stackSm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Thumb(imageUrl: line.imageUrl),
          const SizedBox(width: AppSpacing.stackMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  line.name,
                  style: theme.textTheme.titleSmall,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                if (variant.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    variant,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
                const SizedBox(height: 4),
                Text(
                  '${line.quantity} × ${_formatUsdCents(line.unitPriceCents)}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Text(
            _formatUsdCents(line.lineTotalCents),
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _Thumb extends StatelessWidget {
  const _Thumb({required this.imageUrl});

  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final url = imageUrl.trim();
    return ClipRRect(
      borderRadius: AppRadii.borderSm,
      child: ColoredBox(
        color: colors.surfaceContainer,
        child: url.isEmpty
            ? SizedBox(
                width: 56,
                height: 56,
                child: Icon(
                  Icons.image_outlined,
                  size: 24,
                  color: colors.onSurfaceVariant,
                ),
              )
            : Image.network(
                url,
                width: 56,
                height: 56,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => SizedBox(
                  width: 56,
                  height: 56,
                  child: Icon(
                    Icons.image_outlined,
                    size: 24,
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
      ),
    );
  }
}

String _formatUsdCents(int cents) {
  final sign = cents < 0 ? '-' : '';
  final abs = cents.abs();
  return '$sign\$${abs ~/ 100}.${(abs % 100).toString().padLeft(2, '0')}';
}
