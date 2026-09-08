import 'package:flutter/material.dart';

import '../../../../shared/theme/app_radii.dart';
import '../../../../shared/theme/app_spacing.dart';
import '../../domain/entities/product_sort.dart';

/// Category list sort picker (3.6). Returns the new [ProductSort], or null if dismissed.
Future<ProductSort?> showProductSortSheet(
  BuildContext context, {
  required ProductSort selected,
  bool newestEnabled = true,
}) {
  return showModalBottomSheet<ProductSort>(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadii.lg)),
    ),
    builder: (sheetContext) =>
        ProductSortSheet(selected: selected, newestEnabled: newestEnabled),
  );
}

class ProductSortSheet extends StatelessWidget {
  const ProductSortSheet({
    super.key,
    required this.selected,
    this.newestEnabled = true,
  });

  final ProductSort selected;
  final bool newestEnabled;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.stackSm),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: AppSpacing.stackSm),
            Container(
              width: 32,
              height: 4,
              decoration: BoxDecoration(
                color: colors.onSurfaceVariant.withValues(alpha: 0.4),
                borderRadius: AppRadii.borderFull,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.marginMobile,
                AppSpacing.stackMd,
                AppSpacing.marginMobile,
                AppSpacing.stackSm,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text('Sort by', style: theme.textTheme.titleMedium),
              ),
            ),
            RadioGroup<ProductSort>(
              groupValue: selected,
              onChanged: (value) {
                if (value == null) return;
                if (value == ProductSort.newest && !newestEnabled) return;
                Navigator.of(context).pop(value);
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final option in ProductSort.values)
                    RadioListTile<ProductSort>(
                      value: option,
                      title: Text(option.label),
                      subtitle: option == ProductSort.newest && !newestEnabled
                          ? const Text('Unavailable while a price filter is on')
                          : null,
                      enabled: option != ProductSort.newest || newestEnabled,
                      activeColor: colors.primary,
                      selected: option == selected,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

extension ProductSortLabel on ProductSort {
  String get label => switch (this) {
    ProductSort.newest => 'Newest',
    ProductSort.priceLowHigh => 'Price: Low to High',
    ProductSort.priceHighLow => 'Price: High to Low',
  };
}
