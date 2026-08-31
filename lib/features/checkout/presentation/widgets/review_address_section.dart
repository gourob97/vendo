import 'package:flutter/material.dart';

import '../../../../shared/theme/app_spacing.dart';
import '../../../../shared/widgets/app_buttons.dart';
import '../../domain/entities/address.dart';

/// Read-only delivery address on review (UI_SPECS 7.3).
class ReviewAddressSection extends StatelessWidget {
  const ReviewAddressSection({
    super.key,
    required this.address,
    this.onEdit,
  });

  final Address address;
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Delivery Address',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            if (onEdit != null)
              AppTextActionButton(label: 'Edit', onPressed: onEdit),
          ],
        ),
        const SizedBox(height: AppSpacing.stackSm),
        if (address.recipientName.isNotEmpty)
          Text(address.recipientName, style: theme.textTheme.bodyLarge),
        if (address.streetLine.isNotEmpty)
          Text(
            address.streetLine,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        if (address.localityLine.isNotEmpty)
          Text(
            address.localityLine,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        if (address.country.isNotEmpty)
          Text(
            address.country,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        if (address.phone.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            address.phone,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }
}
