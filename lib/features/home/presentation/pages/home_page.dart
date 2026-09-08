import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../shared/theme/app_spacing.dart';
import '../../../../shared/widgets/app_error_view.dart';
import '../../../../shared/widgets/app_snackbar.dart';
import '../../../products/domain/entities/category.dart';
import '../../domain/entities/promo_banner.dart';
import '../cubit/home_cubit.dart';
import '../widgets/category_shortcuts_section.dart';
import '../widgets/featured_products_section.dart';
import '../widgets/promo_banner_carousel.dart';

/// Home tab — banners (2.3), shortcuts (2.2), featured (2.1), pull-to-refresh (2.4).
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
      body: BlocConsumer<HomeCubit, HomeState>(
        listenWhen: (previous, current) {
          final prev = previous is HomeLoaded ? previous : null;
          final curr = current is HomeLoaded ? current : null;
          if (curr == null) return false;
          return curr.refreshFailure != null &&
              curr.refreshFailure != prev?.refreshFailure;
        },
        listener: (context, state) {
          if (state is! HomeLoaded) return;
          final failure = state.refreshFailure;
          if (failure != null) {
            AppSnackBar.error(context, message: failure.message);
          }
        },
        builder: (context, state) {
          return state.when(
            loading: () => const SingleChildScrollView(
              padding: EdgeInsets.only(top: AppSpacing.stackMd),
              child: Column(
                children: [
                  PromoBannerSkeleton(),
                  SizedBox(height: AppSpacing.stackLg),
                  CategoryShortcutsSkeleton(),
                  SizedBox(height: AppSpacing.stackLg),
                  FeaturedProductsSkeleton(),
                ],
              ),
            ),
            loaded: (featured, categories, banners, _) {
              return RefreshIndicator(
                onRefresh: () => context.read<HomeCubit>().refresh(),
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.only(
                    top: AppSpacing.stackMd,
                    bottom: AppSpacing.stackLg,
                  ),
                  children: [
                    if (banners.isNotEmpty) ...[
                      PromoBannerCarousel(
                        banners: banners,
                        onBannerTap: (banner) =>
                            _openBannerTarget(context, banner, categories),
                      ),
                      const SizedBox(height: AppSpacing.stackLg),
                    ],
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
              );
            },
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

void _openBannerTarget(
  BuildContext context,
  PromoBanner banner,
  List<Category> categories,
) {
  final categoryId = banner.categoryId?.trim();
  if (categoryId != null && categoryId.isNotEmpty) {
    context.go(
      AppRoutes.categoryProducts(categoryId),
      extra: banner.categoryTitle(categories),
    );
    return;
  }
  final productId = banner.productId?.trim();
  if (productId != null && productId.isNotEmpty) {
    context.push(AppRoutes.product(productId));
  }
}
