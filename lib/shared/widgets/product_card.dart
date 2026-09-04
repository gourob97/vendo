import 'package:flutter/material.dart';

import '../theme/app_radii.dart';
import '../theme/app_spacing.dart';

/// Shared product tile (3.3 starter — image, name, price only).
///
/// Ratings and wishlist heart land in later phases.
class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.name,
    required this.priceCents,
    required this.imageUrl,
    this.onTap,
    this.expand = false,
  });

  static const double width = 160;
  static const double height = 248;

  final String name;
  final int priceCents;
  final String imageUrl;
  final VoidCallback? onTap;

  /// When true, fills the parent (category grid) instead of a 160px tile.
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final image = ClipRRect(
      borderRadius: AppRadii.borderMd,
      child: ColoredBox(
        color: colors.surfaceContainer,
        child: SizedBox.expand(
          child: imageUrl.isEmpty
              ? Icon(Icons.image_outlined, color: colors.onSurfaceVariant)
              : Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Icon(
                    Icons.image_outlined,
                    color: colors.onSurfaceVariant,
                  ),
                ),
        ),
      ),
    );

    final content = SizedBox(
      width: expand ? null : width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          expand
              ? Expanded(child: image)
              : AspectRatio(aspectRatio: 1, child: image),
          const SizedBox(height: AppSpacing.stackSm),
          Text(
            name,
            style: theme.textTheme.bodyMedium,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            _formatUsdCents(priceCents),
            style: theme.textTheme.titleLarge?.copyWith(
              color: colors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );

    if (onTap == null) return content;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: content,
    );
  }
}

String _formatUsdCents(int cents) {
  final sign = cents < 0 ? '-' : '';
  final abs = cents.abs();
  return '$sign\$${abs ~/ 100}.${(abs % 100).toString().padLeft(2, '0')}';
}
