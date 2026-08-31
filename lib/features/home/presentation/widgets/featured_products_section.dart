import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../shared/theme/app_radii.dart';
import '../../../../shared/theme/app_spacing.dart';
import '../../../../shared/widgets/product_card.dart';
import '../../../products/domain/entities/product.dart';

/// Home "Featured Products" row (2.1).
class FeaturedProductsSection extends StatelessWidget {
  const FeaturedProductsSection({
    super.key,
    required this.products,
    this.onProductTap,
  });

  final List<Product> products;
  final ValueChanged<Product>? onProductTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.marginMobile,
          ),
          child: Text(
            'Featured Products',
            style: theme.textTheme.headlineSmall,
          ),
        ),
        const SizedBox(height: AppSpacing.stackMd),
        if (products.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.marginMobile,
            ),
            child: Text(
              'No featured products yet.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          )
        else
          SizedBox(
            height: ProductCard.height,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.marginMobile,
              ),
              itemCount: products.length,
              separatorBuilder: (context, index) =>
                  const SizedBox(width: AppSpacing.stackMd),
              itemBuilder: (context, index) {
                final product = products[index];
                final onTap = onProductTap;
                return ProductCard(
                  name: product.name,
                  priceCents: product.priceCents,
                  imageUrl: product.imageUrl,
                  onTap: onTap == null ? null : () => onTap(product),
                );
              },
            ),
          ),
      ],
    );
  }
}

/// Horizontal shimmer matching [ProductCard] size.
class FeaturedProductsSkeleton extends StatelessWidget {
  const FeaturedProductsSkeleton({super.key, this.count = 3});

  final int count;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final base = theme.colorScheme.surfaceContainerHighest;
    final highlight = theme.colorScheme.surfaceContainerLowest;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.marginMobile,
          ),
          child: Text(
            'Featured Products',
            style: theme.textTheme.headlineSmall,
          ),
        ),
        const SizedBox(height: AppSpacing.stackMd),
        SizedBox(
          height: ProductCard.height,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.marginMobile,
            ),
            itemCount: count,
            separatorBuilder: (context, index) =>
                const SizedBox(width: AppSpacing.stackMd),
            itemBuilder: (context, index) => Shimmer.fromColors(
              baseColor: base,
              highlightColor: highlight,
              child: SizedBox(
                width: ProductCard.width,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AspectRatio(
                      aspectRatio: 1,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: base,
                          borderRadius: AppRadii.borderMd,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.stackSm),
                    Container(
                      height: 12,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: base,
                        borderRadius: AppRadii.borderSm,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      height: 14,
                      width: 64,
                      decoration: BoxDecoration(
                        color: base,
                        borderRadius: AppRadii.borderSm,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
