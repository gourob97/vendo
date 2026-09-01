import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/theme/app_radii.dart';
import '../../../../shared/theme/app_spacing.dart';
import '../../../../shared/widgets/app_buttons.dart';
import '../bloc/checkout_bloc.dart';

/// Demo payment (UI_SPECS 7.4 / 7.8). Pay lives in the checkout bottom bar.
class PaymentStep extends StatelessWidget {
  const PaymentStep({
    super.key,
    required this.isOnline,
    required this.isPlacingOrder,
  });

  final bool isOnline;
  final bool isPlacingOrder;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.marginMobile,
        AppSpacing.stackSm,
        AppSpacing.marginMobile,
        AppSpacing.stackLg,
      ),
      children: [
        if (!isOnline) ...[
          const _OfflineBanner(),
          const SizedBox(height: AppSpacing.stackMd),
        ],
        Icon(
          Icons.credit_card_outlined,
          size: 72,
          color: colors.onSurfaceVariant,
        ),
        const SizedBox(height: AppSpacing.stackMd),
        Text(
          'Demo Payment — no real charges',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.stackSm),
        Text(
          'This is a mock checkout for the Vendo demo. No card is charged.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colors.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.stackLg),
        const _DemoCardFields(),
        const SizedBox(height: AppSpacing.stackLg),
        AppSecondaryButton(
          label: 'Back to review',
          onPressed: isPlacingOrder
              ? null
              : () => context.read<CheckoutBloc>().add(
                  const CheckoutEvent.stepRequested(CheckoutStep.review),
                ),
        ),
      ],
    );
  }
}

class _OfflineBanner extends StatelessWidget {
  const _OfflineBanner();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: AppColors.offlineBanner,
      borderRadius: AppRadii.borderMd,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.stackMd),
        child: Row(
          children: [
            const Icon(
              Icons.wifi_off,
              color: AppColors.offlineBannerForeground,
            ),
            const SizedBox(width: AppSpacing.stackSm),
            Expanded(
              child: Text(
                "You're offline. Connect to complete your order.",
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: AppColors.offlineBannerForeground,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DemoCardFields extends StatelessWidget {
  const _DemoCardFields();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Stack(
      children: [
        IgnorePointer(
          child: Opacity(
            opacity: 0.55,
            child: Column(
              children: [
                TextField(
                  enabled: false,
                  decoration: InputDecoration(
                    labelText: 'Card number',
                    hintText: '•••• •••• •••• ••••',
                    filled: true,
                    fillColor: colors.surfaceContainerLow,
                  ),
                ),
                const SizedBox(height: AppSpacing.stackMd),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        enabled: false,
                        decoration: InputDecoration(
                          labelText: 'Expiry',
                          hintText: 'MM / YY',
                          filled: true,
                          fillColor: colors.surfaceContainerLow,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.stackMd),
                    Expanded(
                      child: TextField(
                        enabled: false,
                        decoration: InputDecoration(
                          labelText: 'CVC',
                          hintText: '•••',
                          filled: true,
                          fillColor: colors.surfaceContainerLow,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        Positioned.fill(
          child: Center(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: colors.surface.withValues(alpha: 0.92),
                borderRadius: AppRadii.borderMd,
                border: Border.all(color: colors.outlineVariant),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.stackMd,
                  vertical: AppSpacing.stackSm,
                ),
                child: Text(
                  'Demo mode',
                  style: theme.textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
