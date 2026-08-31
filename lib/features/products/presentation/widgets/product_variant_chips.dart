import 'package:flutter/material.dart';

import '../../../../shared/theme/app_spacing.dart';
import '../../domain/entities/product_detail.dart';

/// Color and size chip rows (4.3). OOS options are disabled.
class ProductVariantChips extends StatelessWidget {
  const ProductVariantChips({
    super.key,
    required this.product,
    required this.selectedColor,
    required this.selectedSize,
    required this.onSelectColor,
    required this.onSelectSize,
  });

  final ProductDetail product;
  final String? selectedColor;
  final String? selectedSize;
  final ValueChanged<String> onSelectColor;
  final ValueChanged<String> onSelectSize;

  @override
  Widget build(BuildContext context) {
    final colors = product.colors;
    final sizes = product.sizes;
    if (colors.isEmpty && sizes.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (colors.isNotEmpty)
          _ChipRow(
            label: 'Color',
            values: colors,
            selected: selectedColor,
            isOutOfStock: product.isColorOutOfStock,
            onSelect: onSelectColor,
          ),
        if (colors.isNotEmpty && sizes.isNotEmpty)
          const SizedBox(height: AppSpacing.stackMd),
        if (sizes.isNotEmpty)
          _ChipRow(
            label: 'Size',
            values: sizes,
            selected: selectedSize,
            isOutOfStock: (size) =>
                product.isSizeOutOfStock(size, selectedColor: selectedColor),
            onSelect: onSelectSize,
          ),
      ],
    );
  }
}

class _ChipRow extends StatelessWidget {
  const _ChipRow({
    required this.label,
    required this.values,
    required this.selected,
    required this.isOutOfStock,
    required this.onSelect,
  });

  final String label;
  final List<String> values;
  final String? selected;
  final bool Function(String value) isOutOfStock;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: theme.textTheme.titleMedium),
        const SizedBox(height: AppSpacing.stackSm),
        Wrap(
          spacing: AppSpacing.stackSm,
          runSpacing: AppSpacing.stackSm,
          children: [
            for (final value in values)
              _VariantChip(
                label: value,
                selected: value == selected,
                outOfStock: isOutOfStock(value),
                onSelected: () => onSelect(value),
                primary: colors.primary,
                onPrimary: colors.onPrimary,
                onSurface: colors.onSurface,
                onSurfaceVariant: colors.onSurfaceVariant,
              ),
          ],
        ),
      ],
    );
  }
}

class _VariantChip extends StatelessWidget {
  const _VariantChip({
    required this.label,
    required this.selected,
    required this.outOfStock,
    required this.onSelected,
    required this.primary,
    required this.onPrimary,
    required this.onSurface,
    required this.onSurfaceVariant,
  });

  final String label;
  final bool selected;
  final bool outOfStock;
  final VoidCallback onSelected;
  final Color primary;
  final Color onPrimary;
  final Color onSurface;
  final Color onSurfaceVariant;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(
        label,
        style: TextStyle(
          decoration: outOfStock ? TextDecoration.lineThrough : null,
          color: selected
              ? onPrimary
              : outOfStock
              ? onSurfaceVariant
              : onSurface,
        ),
      ),
      selected: selected,
      showCheckmark: false,
      selectedColor: primary,
      onSelected: outOfStock ? null : (_) => onSelected(),
    );
  }
}
