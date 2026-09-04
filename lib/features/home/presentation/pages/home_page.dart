import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../shared/theme/app_spacing.dart';
import '../../../../shared/widgets/app_error_view.dart';
import '../cubit/home_cubit.dart';
import '../widgets/category_shortcuts_section.dart';
import '../widgets/featured_products_section.dart';

/// Home tab — category shortcuts (2.2) and featured products (2.1).
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(
          'Vendo',
          style: theme.textTheme.headlineSmall?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: 'Search',
            onPressed: () => context.push(AppRoutes.search),
          ),
        ],
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          return state.when(
            loading: () => const SingleChildScrollView(
              padding: EdgeInsets.only(top: AppSpacing.stackMd),
              child: Column(
                children: [
                  CategoryShortcutsSkeleton(),
                  SizedBox(height: AppSpacing.stackLg),
                  FeaturedProductsSkeleton(),
                ],
              ),
            ),
            loaded: (featured, categories) => ListView(
              padding: const EdgeInsets.only(top: AppSpacing.stackMd),
              children: [
                CategoryShortcutsSection(
                  categories: categories,
                  onCategoryTap: (category) => context.go(
                    AppRoutes.categoryProducts(category.id),
                    extra: category.name,
                  ),
                ),
                const SizedBox(height: AppSpacing.stackLg),
                FeaturedProductsSection(
                  products: featured,
                  onProductTap: (product) => context.push(
                    AppRoutes.product(product.id),
                    extra: product.name,
                  ),
                ),
              ],
            ),
            error: (failure) => AppErrorView(
              message: failure.message,
              onRetry: () => context.read<HomeCubit>().load(),
            ),
          );
        },
      ),
    );
  }
}
