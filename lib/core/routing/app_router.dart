import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../dev/theme_gallery_page.dart';
import '../../features/cart/presentation/pages/cart_placeholder_page.dart';
import '../../features/home/presentation/pages/home_placeholder_page.dart';
import '../../features/orders/presentation/pages/orders_placeholder_page.dart';
import '../../features/products/presentation/pages/categories_placeholder_page.dart';
import '../../features/profile/presentation/pages/profile_placeholder_page.dart';
import '../../features/shell/presentation/pages/main_shell_page.dart';
import 'app_routes.dart';

/// Builds the app [GoRouter].
///
/// Auth redirects land in Phase 1. Shell uses [StatefulShellRoute] so each
/// tab keeps its own navigation stack (indexed stack).
GoRouter createAppRouter({
  required VoidCallback onToggleTheme,
}) {
  return GoRouter(
    initialLocation: AppRoutes.home,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainShellPage(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                builder: (context, state) => const HomePlaceholderPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.categories,
                builder: (context, state) =>
                    const CategoriesPlaceholderPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.cart,
                builder: (context, state) => const CartPlaceholderPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.orders,
                builder: (context, state) => const OrdersPlaceholderPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                builder: (context, state) => ProfilePlaceholderPage(
                  onToggleTheme: onToggleTheme,
                ),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.themeGallery,
        builder: (context, state) => ThemeGalleryPage(
          onToggleTheme: onToggleTheme,
        ),
      ),
    ],
  );
}
