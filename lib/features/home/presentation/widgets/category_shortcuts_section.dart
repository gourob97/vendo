import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../shared/theme/app_radii.dart';
import '../../../../shared/theme/app_spacing.dart';
import '../../../products/domain/entities/category.dart';

/// Home "Shop by Category" grid (2.2).
class CategoryShortcutsSection extends StatelessWidget {
  const CategoryShortcutsSection({
    super.key,
    required this.categories,
    this.onCategoryTap,
  });

  final List<Category> categories;
  final ValueChanged<Category>? onCategoryTap;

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
          child: Text('Shop by Category', style: theme.textTheme.headlineSmall),
        ),
        const SizedBox(height: AppSpacing.stackMd),
        if (categories.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.marginMobile,
            ),
            child: Text(
              'No categories yet.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          )
        else
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.marginMobile,
            ),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: categories.length,
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 180,
                mainAxisSpacing: AppSpacing.gutterMobile,
                crossAxisSpacing: AppSpacing.gutterMobile,
                childAspectRatio: 0.78,
              ),
              itemBuilder: (context, index) {
                final category = categories[index];
                return _CategoryTile(
                  category: category,
                  onTap: onCategoryTap == null
                      ? null
                      : () => onCategoryTap!(category),
                );
              },
            ),
          ),
      ],
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({required this.category, this.onTap});

  final Category category;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AspectRatio(
          aspectRatio: 1,
          child: ClipRRect(
            borderRadius: AppRadii.borderMd,
            child: ColoredBox(
              color: colors.surfaceContainer,
              child: category.imageUrl.isEmpty
                  ? Icon(
                      Icons.category_outlined,
                      color: colors.onSurfaceVariant,
                    )
                  : Image.network(
                      category.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Icon(
                        Icons.category_outlined,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.stackSm),
        Text(
          category.name,
          style: theme.textTheme.titleLarge,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );

    if (onTap == null) return content;

    return GestureDetector(onTap: onTap, child: content);
  }
}

/// Two-tile shimmer matching [CategoryShortcutsSection].
class CategoryShortcutsSkeleton extends StatelessWidget {
  const CategoryShortcutsSkeleton({super.key});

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
          child: Text('Shop by Category', style: theme.textTheme.headlineSmall),
        ),
        const SizedBox(height: AppSpacing.stackMd),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.marginMobile,
          ),
          child: Row(
            children: [
              Expanded(child: _tileShimmer(base, highlight)),
              const SizedBox(width: AppSpacing.gutterMobile),
              Expanded(child: _tileShimmer(base, highlight)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _tileShimmer(Color base, Color highlight) {
    return Shimmer.fromColors(
      baseColor: base,
      highlightColor: highlight,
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
            height: 14,
            width: 96,
            decoration: BoxDecoration(
              color: base,
              borderRadius: AppRadii.borderSm,
            ),
          ),
        ],
      ),
    );
  }
}
