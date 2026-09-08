import 'package:flutter/material.dart';

import '../../../../shared/theme/app_spacing.dart';
import '../../domain/entities/product_filter.dart';

/// Removable price-filter chip (5.4). Category is owned by the search chip bar.
class ProductActiveFilterBar extends StatelessWidget {
  const ProductActiveFilterBar({
    super.key,
    required this.filter,
    required this.onRemoved,
  });

  final ProductFilter filter;
  final ValueChanged<ProductFilter> onRemoved;

  @override
  Widget build(BuildContext context) {
    final priceLabel = filter.priceChipLabel;
    if (priceLabel == null) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.marginMobile,
        AppSpacing.stackSm,
        AppSpacing.marginMobile,
        0,
      ),
      child: Wrap(
        spacing: AppSpacing.stackSm,
        runSpacing: AppSpacing.stackSm,
        children: [
          InputChip(
            label: Text(priceLabel),
            onDeleted: () => onRemoved(filter.withoutPrice()),
          ),
        ],
      ),
    );
  }
}
