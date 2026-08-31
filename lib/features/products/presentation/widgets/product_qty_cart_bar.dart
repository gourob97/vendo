import 'package:flutter/material.dart';

import '../../../../shared/theme/app_radii.dart';
import '../../../../shared/theme/app_spacing.dart';
import '../../../../shared/widgets/app_buttons.dart';

/// Sticky qty stepper + add-to-cart CTA (4.5, 4.6).
class ProductQtyCartBar extends StatelessWidget {
  const ProductQtyCartBar({
    super.key,
    required this.quantity,
    required this.canDecrement,
    required this.canIncrement,
    required this.canAddToCart,
    required this.onDecrement,
    required this.onIncrement,
    required this.onAddToCart,
  });

  final int quantity;
  final bool canDecrement;
  final bool canIncrement;
  final bool canAddToCart;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;
  final VoidCallback onAddToCart;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Material(
      color: colors.surface,
      elevation: 8,
      shadowColor: colors.shadow.withValues(alpha: 0.2),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.marginMobile,
            AppSpacing.stackSm,
            AppSpacing.marginMobile,
            AppSpacing.stackSm,
          ),
          child: Row(
            children: [
              _QuantityStepper(
                quantity: quantity,
                canDecrement: canDecrement,
                canIncrement: canIncrement,
                onDecrement: onDecrement,
                onIncrement: onIncrement,
              ),
              const SizedBox(width: AppSpacing.stackMd),
              Expanded(
                child: SizedBox(
                  height: AppSpacing.minTouchTarget,
                  width: double.infinity,
                  child: AppPrimaryButton(
                    label: 'Add to Cart',
                    icon: Icons.shopping_bag_outlined,
                    onPressed: canAddToCart ? onAddToCart : null,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuantityStepper extends StatelessWidget {
  const _QuantityStepper({
    required this.quantity,
    required this.canDecrement,
    required this.canIncrement,
    required this.onDecrement,
    required this.onIncrement,
  });

  final int quantity;
  final bool canDecrement;
  final bool canIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SizedBox(
      height: 40,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border.all(color: colors.outlineVariant),
          borderRadius: AppRadii.borderInteractive,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              visualDensity: VisualDensity.compact,
              onPressed: canDecrement ? onDecrement : null,
              icon: const Icon(Icons.remove, size: 20),
            ),
            SizedBox(
              width: 28,
              child: Text(
                '$quantity',
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium,
              ),
            ),
            IconButton(
              visualDensity: VisualDensity.compact,
              onPressed: canIncrement ? onIncrement : null,
              icon: const Icon(Icons.add, size: 20),
            ),
          ],
        ),
      ),
    );
  }
}
