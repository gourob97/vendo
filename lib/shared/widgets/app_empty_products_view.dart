import 'package:flutter/material.dart';

import '../theme/app_spacing.dart';
import 'app_buttons.dart';

/// Empty category / catalog grid (UI_SPECS §3.5).
class AppEmptyProductsView extends StatelessWidget {
  const AppEmptyProductsView({super.key, this.onBrowseCategories});

  final VoidCallback? onBrowseCategories;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.marginMobile),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.shopping_bag_outlined,
              size: 56,
              color: colors.onSurfaceVariant,
            ),
            const SizedBox(height: AppSpacing.stackMd),
            Text(
              'No products here yet',
              style: theme.textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.stackSm),
            Text(
              'Check back soon or explore other categories.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            if (onBrowseCategories != null) ...[
              const SizedBox(height: AppSpacing.stackLg),
              AppSecondaryButton(
                label: 'Browse Categories',
                onPressed: onBrowseCategories,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
