import 'package:flutter/material.dart';

import '../../../../shared/theme/app_spacing.dart';
import '../bloc/checkout_bloc.dart';

/// Address → Review → Payment indicator (UI_SPECS 7.1).
class CheckoutStepper extends StatelessWidget {
  const CheckoutStepper({
    super.key,
    required this.current,
    this.onAddressTap,
    this.onReviewTap,
  });

  final CheckoutStep current;
  final VoidCallback? onAddressTap;
  final VoidCallback? onReviewTap;

  @override
  Widget build(BuildContext context) {
    final pastAddress = current != CheckoutStep.address;
    final onPayment = current == CheckoutStep.payment;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.marginMobile,
        AppSpacing.stackMd,
        AppSpacing.marginMobile,
        AppSpacing.stackSm,
      ),
      child: Row(
        children: [
          _Step(
            index: 1,
            label: 'Address',
            isActive: true,
            isCurrent: current == CheckoutStep.address,
            onTap: pastAddress ? onAddressTap : null,
          ),
          _Connector(isComplete: pastAddress),
          _Step(
            index: 2,
            label: 'Review',
            isActive: pastAddress,
            isCurrent: current == CheckoutStep.review,
            onTap: onPayment ? onReviewTap : null,
          ),
          _Connector(isComplete: onPayment),
          _Step(
            index: 3,
            label: 'Payment',
            isActive: onPayment,
            isCurrent: onPayment,
          ),
        ],
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({
    required this.index,
    required this.label,
    required this.isActive,
    required this.isCurrent,
    this.onTap,
  });

  final int index;
  final String label;
  final bool isActive;
  final bool isCurrent;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final circleColor = isActive ? colors.primary : colors.outlineVariant;
    final textColor = isActive ? colors.primary : colors.onSurfaceVariant;

    final column = Column(
      children: [
        Container(
          width: 28,
          height: 28,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isCurrent ? circleColor : colors.surface,
            border: Border.all(color: circleColor, width: 2),
          ),
          child: Text(
            '$index',
            style: theme.textTheme.labelMedium?.copyWith(
              color: isCurrent ? colors.onPrimary : textColor,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: textColor,
            fontWeight: isCurrent ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ],
    );

    if (onTap == null) return Expanded(child: column);
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: column,
      ),
    );
  }
}

class _Connector extends StatelessWidget {
  const _Connector({required this.isComplete});

  final bool isComplete;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Divider(
          color: isComplete ? colors.primary : colors.outlineVariant,
          thickness: 2,
        ),
      ),
    );
  }
}
