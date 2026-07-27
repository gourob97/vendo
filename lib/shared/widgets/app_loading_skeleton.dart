import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../theme/app_radii.dart';
import '../theme/app_spacing.dart';

/// Shimmer placeholders matching a product-card grid (UI_SPECS §16.1).
class AppProductGridSkeleton extends StatelessWidget {
  const AppProductGridSkeleton({
    super.key,
    this.itemCount = 4,
  });

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context).colorScheme.surfaceContainerHighest;
    final highlight = Theme.of(context).colorScheme.surfaceContainerLowest;

    return Shimmer.fromColors(
      baseColor: base,
      highlightColor: highlight,
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        gridDelegate: const SpecGridDelegate(),
        itemCount: itemCount,
        itemBuilder: (context, index) => const _SkeletonCard(),
      ),
    );
  }
}

/// Compact single-line / block skeleton for lists and forms.
class AppBlockSkeleton extends StatelessWidget {
  const AppBlockSkeleton({
    super.key,
    this.height = 16,
    this.width,
  });

  final double height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context).colorScheme.surfaceContainerHighest;
    final highlight = Theme.of(context).colorScheme.surfaceContainerLowest;

    return Shimmer.fromColors(
      baseColor: base,
      highlightColor: highlight,
      child: Container(
        height: height,
        width: width ?? double.infinity,
        decoration: BoxDecoration(
          color: base,
          borderRadius: AppRadii.borderSm,
        ),
      ),
    );
  }
}

class SpecGridDelegate extends SliverGridDelegateWithFixedCrossAxisCount {
  const SpecGridDelegate()
      : super(
          crossAxisCount: 2,
          mainAxisSpacing: AppSpacing.gutterMobile,
          crossAxisSpacing: AppSpacing.gutterMobile,
          childAspectRatio: 0.72,
        );
}

class _SkeletonCard extends StatelessWidget {
  const _SkeletonCard();

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.surfaceContainerHighest;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AspectRatio(
          aspectRatio: 1,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: color,
              borderRadius: AppRadii.borderMd,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.stackSm),
        Container(
          height: 12,
          width: double.infinity,
          decoration: BoxDecoration(
            color: color,
            borderRadius: AppRadii.borderSm,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          height: 12,
          width: 80,
          decoration: BoxDecoration(
            color: color,
            borderRadius: AppRadii.borderSm,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          height: 14,
          width: 48,
          decoration: BoxDecoration(
            color: color,
            borderRadius: AppRadii.borderSm,
          ),
        ),
      ],
    );
  }
}
