import 'package:flutter/material.dart';

import '../../../../shared/theme/app_spacing.dart';
import '../../domain/checkout_pricing.dart';
import '../../domain/entities/checkout_config.dart';

/// Subtotal, shipping, tax, total (UI_SPECS 7.3).
class ReviewTotals extends StatelessWidget {
  const ReviewTotals({
    super.key,
    required this.subtotalCents,
    required this.config,
  });

  final int subtotalCents;
  final CheckoutConfig config;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final tax = CheckoutPricing.taxCents(
      subtotalCents: subtotalCents,
      config: config,
    );
    final total = CheckoutPricing.totalCents(
      subtotalCents: subtotalCents,
      config: config,
    );

    TextStyle? rowStyle() => theme.textTheme.bodyLarge;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Payment Summary',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: AppSpacing.stackMd),
        _Row(
          label: 'Subtotal',
          value: _formatUsdCents(subtotalCents),
          style: rowStyle(),
        ),
        const SizedBox(height: AppSpacing.stackSm),
        _Row(
          label: 'Shipping',
          value: _formatUsdCents(config.shippingCents),
          style: rowStyle(),
        ),
        const SizedBox(height: AppSpacing.stackSm),
        _Row(
          label: 'Tax',
          value: _formatUsdCents(tax),
          style: rowStyle(),
        ),
        const SizedBox(height: AppSpacing.stackMd),
        Divider(color: colors.outlineVariant),
        const SizedBox(height: AppSpacing.stackMd),
        _Row(
          label: 'Total',
          value: _formatUsdCents(total),
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.label,
    required this.value,
    this.style,
  });

  final String label;
  final String value;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(label, style: style),
        const Spacer(),
        Text(value, style: style),
      ],
    );
  }
}

String _formatUsdCents(int cents) {
  final sign = cents < 0 ? '-' : '';
  final abs = cents.abs();
  return '$sign\$${abs ~/ 100}.${(abs % 100).toString().padLeft(2, '0')}';
}
