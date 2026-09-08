import 'package:flutter/material.dart';

import '../theme/app_spacing.dart';
import 'app_buttons.dart';

/// Empty search / filtered-grid state (UI_SPECS §5.5).
class AppEmptySearchView extends StatelessWidget {
  const AppEmptySearchView({
    super.key,
    this.title = 'No results found',
    this.subtitle,
    this.onClearFilters,
  });

  final String title;
  final String? subtitle;
  final VoidCallback? onClearFilters;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final hasFilters = onClearFilters != null;
    final body =
        subtitle ??
        (hasFilters
            ? 'Try different keywords or remove filters.'
            : 'Try different keywords.');

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.marginMobile),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.search_off, size: 56, color: colors.onSurfaceVariant),
            const SizedBox(height: AppSpacing.stackMd),
            Text(
              title,
              style: theme.textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.stackSm),
            Text(
              body,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            if (hasFilters) ...[
              const SizedBox(height: AppSpacing.stackLg),
              AppSecondaryButton(
                label: 'Clear Filters',
                onPressed: onClearFilters,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
