import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../shared/theme/app_spacing.dart';
import '../../../../shared/widgets/app_empty_products_view.dart';
import '../../../../shared/widgets/app_empty_search_view.dart';
import '../../../../shared/widgets/app_error_view.dart';
import '../../../../shared/widgets/app_loading_skeleton.dart';
import '../../../../shared/widgets/product_card.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/product_filter.dart';
import '../bloc/product_list_bloc.dart';
import '../widgets/product_active_filter_bar.dart';
import '../widgets/product_filter_sheet.dart';
import '../widgets/product_sort_sheet.dart';

/// Category product grid (3.2) with infinite scroll (3.4), empty state (3.5),
/// basic sort (3.6), and price filters (5.3–5.4).
class ProductListPage extends StatelessWidget {
  const ProductListPage({super.key, required this.categoryName});

  final String categoryName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(categoryName),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go(AppRoutes.categories);
            }
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.sort),
            tooltip: 'Sort',
            onPressed: () => _openSortSheet(context),
          ),
          BlocBuilder<ProductListBloc, ProductListState>(
            buildWhen: (previous, current) =>
                previous.selectedFilter != current.selectedFilter,
            builder: (context, state) {
              return _FilterIconButton(
                isActive: state.selectedFilter.hasPriceBounds,
                onPressed: () => _openFilterSheet(context),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<ProductListBloc, ProductListState>(
        builder: (context, state) {
          return state.when(
            loading: (_, _) => const Padding(
              padding: EdgeInsets.all(AppSpacing.marginMobile),
              child: AppProductGridSkeleton(),
            ),
            loaded:
                (
                  products,
                  nextCursor,
                  _,
                  filter,
                  isLoadingMore,
                  loadMoreFailure,
                ) {
                  if (products.isEmpty) {
                    if (filter.isActive) {
                      return AppEmptySearchView(
                        title: 'No products match these filters',
                        subtitle: 'Try a wider price range.',
                        onClearFilters: () => context
                            .read<ProductListBloc>()
                            .add(const ProductListEvent.filtersCleared()),
                      );
                    }
                    return AppEmptyProductsView(
                      onBrowseCategories: () =>
                          context.go(AppRoutes.categories),
                    );
                  }
                  return _ProductGrid(
                    products: products,
                    filter: filter,
                    hasMore: nextCursor != null,
                    isLoadingMore: isLoadingMore,
                    loadMoreFailure: loadMoreFailure,
                  );
                },
            error: (failure, _, _) => AppErrorView(
              message: failure.message,
              onRetry: () => context.read<ProductListBloc>().add(
                const ProductListEvent.retried(),
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _openSortSheet(BuildContext context) async {
    final bloc = context.read<ProductListBloc>();
    final next = await showProductSortSheet(
      context,
      selected: bloc.state.selectedSort,
      newestEnabled: !bloc.state.selectedFilter.hasPriceBounds,
    );
    if (next == null || !context.mounted) return;
    bloc.add(ProductListEvent.sortChanged(next));
  }

  Future<void> _openFilterSheet(BuildContext context) async {
    final bloc = context.read<ProductListBloc>();
    final next = await showProductFilterSheet(
      context,
      selected: bloc.state.selectedFilter,
    );
    if (next == null || !context.mounted) return;
    bloc.add(ProductListEvent.filtersChanged(next));
  }
}

class _FilterIconButton extends StatelessWidget {
  const _FilterIconButton({required this.isActive, required this.onPressed});

  final bool isActive;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'Filter',
      onPressed: onPressed,
      icon: Badge(
        isLabelVisible: isActive,
        smallSize: 8,
        child: const Icon(Icons.filter_alt),
      ),
    );
  }
}

class _ProductGrid extends StatelessWidget {
  const _ProductGrid({
    required this.products,
    required this.filter,
    required this.hasMore,
    required this.isLoadingMore,
    required this.loadMoreFailure,
  });

  final List<Product> products;
  final ProductFilter filter;
  final bool hasMore;
  final bool isLoadingMore;
  final Failure? loadMoreFailure;

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (hasMore &&
            !isLoadingMore &&
            notification.metrics.extentAfter < 240) {
          context.read<ProductListBloc>().add(
            const ProductListEvent.loadMoreRequested(),
          );
        }
        return false;
      },
      child: CustomScrollView(
        slivers: [
          if (filter.isActive)
            SliverToBoxAdapter(
              child: ProductActiveFilterBar(
                filter: filter,
                onRemoved: (next) => context.read<ProductListBloc>().add(
                  ProductListEvent.filtersChanged(next),
                ),
              ),
            ),
          SliverPadding(
            padding: const EdgeInsets.all(AppSpacing.marginMobile),
            sliver: SliverGrid(
              gridDelegate: const SpecGridDelegate(),
              delegate: SliverChildBuilderDelegate((context, index) {
                final product = products[index];
                return ProductCard(
                  name: product.name,
                  priceCents: product.priceCents,
                  imageUrl: product.imageUrl,
                  expand: true,
                  onTap: () => context.push(
                    AppRoutes.product(product.id),
                    extra: product.name,
                  ),
                );
              }, childCount: products.length),
            ),
          ),
          if (isLoadingMore)
            const SliverToBoxAdapter(child: _LoadingMoreFooter()),
          if (loadMoreFailure != null)
            SliverToBoxAdapter(
              child: _LoadMoreRetryFooter(
                onRetry: () => context.read<ProductListBloc>().add(
                  const ProductListEvent.loadMoreRequested(),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _LoadingMoreFooter extends StatelessWidget {
  const _LoadingMoreFooter();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(
        left: AppSpacing.marginMobile,
        right: AppSpacing.marginMobile,
        bottom: AppSpacing.stackLg,
      ),
      child: Column(
        children: [
          const SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
          const SizedBox(height: AppSpacing.stackSm),
          Text(
            'Loading more...',
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _LoadMoreRetryFooter extends StatelessWidget {
  const _LoadMoreRetryFooter({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.stackLg),
      child: TextButton(
        onPressed: onRetry,
        child: const Text('Could not load more. Retry'),
      ),
    );
  }
}
