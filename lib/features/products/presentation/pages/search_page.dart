import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../shared/theme/app_spacing.dart';
import '../../../../shared/widgets/app_empty_search_view.dart';
import '../../../../shared/widgets/app_error_view.dart';
import '../../../../shared/widgets/app_loading_skeleton.dart';
import '../../../../shared/widgets/product_card.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/product_filter.dart';
import '../bloc/search_bloc.dart';
import '../cubit/categories_cubit.dart';
import '../widgets/product_active_filter_bar.dart';
import '../widgets/product_filter_sheet.dart';

/// Product text search (5.1) with category chips (5.2), price filter (5.3),
/// clear (5.4), and no-results state (5.5).
class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _focusNode = FocusNode();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    context.read<SearchBloc>().add(SearchEvent.queryChanged(value));
  }

  void _onClear() {
    _controller.clear();
    context.read<SearchBloc>().add(const SearchEvent.cleared());
    _focusNode.requestFocus();
  }

  Future<void> _openFilterSheet(
    BuildContext context, {
    required ProductFilter selected,
  }) async {
    final next = await showProductFilterSheet(context, selected: selected);
    if (next == null || !context.mounted) return;
    context.read<SearchBloc>().add(SearchEvent.filtersChanged(next));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final categories = context.watch<CategoriesCubit>().state.maybeWhen(
      loaded: (items) => items,
      orElse: () => const <Category>[],
    );

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go(AppRoutes.home);
            }
          },
        ),
        title: Padding(
          padding: const EdgeInsets.only(right: AppSpacing.stackSm),
          child: TextField(
            controller: _controller,
            focusNode: _focusNode,
            onChanged: _onChanged,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: 'Search products...',
              prefixIcon: Icon(Icons.search, color: colors.onSurfaceVariant),
              suffixIcon: ValueListenableBuilder<TextEditingValue>(
                valueListenable: _controller,
                builder: (context, value, _) {
                  if (value.text.isEmpty) return const SizedBox.shrink();
                  return IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: _onClear,
                  );
                },
              ),
              filled: true,
              fillColor: colors.surfaceContainerHighest,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.stackMd,
                vertical: AppSpacing.stackSm,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: colors.primary, width: 1),
              ),
            ),
          ),
        ),
        actions: [
          BlocBuilder<SearchBloc, SearchState>(
            buildWhen: (previous, current) =>
                previous.selectedFilter != current.selectedFilter,
            builder: (context, state) {
              return IconButton(
                tooltip: 'Filter',
                onPressed: () =>
                    _openFilterSheet(context, selected: state.selectedFilter),
                icon: Badge(
                  isLabelVisible: state.selectedFilter.hasPriceBounds,
                  smallSize: 8,
                  child: const Icon(Icons.filter_alt),
                ),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<SearchBloc, SearchState>(
        builder: (context, state) {
          final filter = state.selectedFilter;
          final showCategoryChips =
              state is! SearchIdle && categories.isNotEmpty;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (showCategoryChips)
                _CategoryChipBar(
                  categories: categories,
                  selectedId: filter.categoryId,
                  onSelected: (id) {
                    context.read<SearchBloc>().add(
                      SearchEvent.filtersChanged(
                        ProductFilter(
                          categoryId: id,
                          minPriceCents: filter.minPriceCents,
                          maxPriceCents: filter.maxPriceCents,
                        ),
                      ),
                    );
                  },
                ),
              ProductActiveFilterBar(
                filter: filter,
                onRemoved: (next) => context.read<SearchBloc>().add(
                  SearchEvent.filtersChanged(next),
                ),
              ),
              Expanded(child: _SearchBody(state: state)),
            ],
          );
        },
      ),
    );
  }
}

class _CategoryChipBar extends StatelessWidget {
  const _CategoryChipBar({
    required this.categories,
    required this.selectedId,
    required this.onSelected,
  });

  final List<Category> categories;
  final String? selectedId;
  final ValueChanged<String?> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.marginMobile,
          vertical: AppSpacing.stackSm,
        ),
        children: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.stackSm),
            child: ChoiceChip(
              label: const Text('All'),
              selected: selectedId == null || selectedId!.isEmpty,
              onSelected: (_) => onSelected(null),
            ),
          ),
          for (final category in categories)
            Padding(
              padding: const EdgeInsets.only(right: AppSpacing.stackSm),
              child: ChoiceChip(
                label: Text(category.name),
                selected: selectedId == category.id,
                onSelected: (_) => onSelected(category.id),
              ),
            ),
        ],
      ),
    );
  }
}

class _SearchBody extends StatelessWidget {
  const _SearchBody({required this.state});

  final SearchState state;

  @override
  Widget build(BuildContext context) {
    return state.when(
      idle: (_) => Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.marginMobile),
          child: Text(
            'Search by product name',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
      loading: (_) => const Padding(
        padding: EdgeInsets.all(AppSpacing.marginMobile),
        child: AppProductGridSkeleton(),
      ),
      loaded: (products, _, filter) {
        if (products.isEmpty) {
          return AppEmptySearchView(
            onClearFilters: filter.isActive
                ? () => context.read<SearchBloc>().add(
                    const SearchEvent.filtersCleared(),
                  )
                : null,
          );
        }
        return _SearchResultsGrid(products: products);
      },
      error: (failure, _, _) => AppErrorView(
        message: failure.message,
        onRetry: () =>
            context.read<SearchBloc>().add(const SearchEvent.retried()),
      ),
    );
  }
}

class _SearchResultsGrid extends StatelessWidget {
  const _SearchResultsGrid({required this.products});

  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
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
      ],
    );
  }
}
