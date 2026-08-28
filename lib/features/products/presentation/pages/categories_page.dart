import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../shared/theme/app_radii.dart';
import '../../../../shared/theme/app_spacing.dart';
import '../../../../shared/widgets/app_error_view.dart';
import '../../domain/entities/category.dart';
import '../cubit/categories_cubit.dart';

/// Categories tab — full category list (3.1).
class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Categories')),
      body: BlocBuilder<CategoriesCubit, CategoriesState>(
        builder: (context, state) {
          return state.when(
            loading: () => const _CategoriesSkeleton(),
            loaded: (categories) {
              if (categories.isEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.marginMobile),
                    child: Text(
                      'No categories yet.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                );
              }
              return ListView.separated(
                padding: const EdgeInsets.symmetric(
                  vertical: AppSpacing.stackSm,
                ),
                itemCount: categories.length,
                separatorBuilder: (context, index) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final category = categories[index];
                  return _CategoryRow(
                    category: category,
                    onTap: () => context.go(
                      AppRoutes.categoryProducts(category.id),
                      extra: category.name,
                    ),
                  );
                },
              );
            },
            error: (failure) => AppErrorView(
              message: failure.message,
              onRetry: () => context.read<CategoriesCubit>().load(),
            ),
          );
        },
      ),
    );
  }
}

class _CategoryRow extends StatelessWidget {
  const _CategoryRow({required this.category, required this.onTap});

  final Category category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.marginMobile,
        vertical: AppSpacing.stackSm,
      ),
      leading: SizedBox(
        width: 56,
        height: 56,
        child: ClipRRect(
          borderRadius: AppRadii.borderInteractive,
          child: ColoredBox(
            color: colors.surfaceContainer,
            child: category.imageUrl.isEmpty
                ? Icon(Icons.category_outlined, color: colors.onSurfaceVariant)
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
      title: Text(category.name, style: theme.textTheme.titleLarge),
      subtitle: Text(
        _itemCountLabel(category.productCount),
        style: theme.textTheme.bodySmall?.copyWith(
          color: colors.onSurfaceVariant,
        ),
      ),
      trailing: Icon(Icons.chevron_right, color: colors.outline),
      onTap: onTap,
    );
  }
}

class _CategoriesSkeleton extends StatelessWidget {
  const _CategoriesSkeleton();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final base = theme.colorScheme.surfaceContainerHighest;
    final highlight = theme.colorScheme.surfaceContainerLowest;

    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.stackSm),
      itemCount: 4,
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: base,
          highlightColor: highlight,
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.marginMobile,
              vertical: AppSpacing.stackSm,
            ),
            leading: Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: base,
                borderRadius: AppRadii.borderInteractive,
              ),
            ),
            title: Container(
              height: 14,
              width: 120,
              decoration: BoxDecoration(
                color: base,
                borderRadius: AppRadii.borderSm,
              ),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Container(
                height: 10,
                width: 64,
                decoration: BoxDecoration(
                  color: base,
                  borderRadius: AppRadii.borderSm,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

String _itemCountLabel(int count) {
  return count == 1 ? '1 item' : '$count items';
}
