import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../dev/theme_gallery_page.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/auth/presentation/cubit/forgot_password_cubit.dart';
import '../../features/auth/presentation/cubit/login_cubit.dart';
import '../../features/auth/presentation/cubit/register_cubit.dart';
import '../../features/auth/presentation/pages/forgot_password_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/auth/presentation/pages/splash_page.dart';
import '../../features/cart/presentation/pages/cart_placeholder_page.dart';
import '../../features/home/presentation/pages/home_placeholder_page.dart';
import '../../features/orders/presentation/pages/orders_placeholder_page.dart';
import '../../features/products/presentation/pages/categories_placeholder_page.dart';
import '../../features/profile/presentation/pages/profile_placeholder_page.dart';
import '../../features/shell/presentation/pages/main_shell_page.dart';
import '../di/injector.dart';
import 'app_routes.dart';
import 'go_router_refresh_stream.dart';

/// Builds the app [GoRouter].
///
/// [AuthBloc] drives redirects: splash while unknown, then login or home.
GoRouter createAppRouter({
  required VoidCallback onToggleTheme,
  required AuthBloc authBloc,
}) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    refreshListenable: GoRouterRefreshStream(authBloc.stream),
    redirect: (context, state) {
      final loc = state.matchedLocation;
      final isSplash = loc == AppRoutes.splash;
      final isLogin = loc == AppRoutes.login;
      final isRegister = loc == AppRoutes.register;
      final isForgotPassword = loc == AppRoutes.forgotPassword;
      final isPublicAuth = isLogin || isRegister || isForgotPassword;

      return authBloc.state.when(
        unknown: () => isSplash ? null : AppRoutes.splash,
        unauthenticated: () => isPublicAuth ? null : AppRoutes.login,
        authenticated: (_) =>
            (isSplash || isPublicAuth) ? AppRoutes.home : null,
      );
    },
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => BlocProvider(
          create: (_) => LoginCubit(
            authRepository: injector.resolve<AuthRepository>(),
          ),
          child: const LoginPage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => BlocProvider(
          create: (_) => RegisterCubit(
            authRepository: injector.resolve<AuthRepository>(),
          ),
          child: const RegisterPage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (context, state) {
          final extra = state.extra;
          final initialEmail = extra is String ? extra : '';
          return BlocProvider(
            create: (_) => ForgotPasswordCubit(
              authRepository: injector.resolve<AuthRepository>(),
            ),
            child: ForgotPasswordPage(initialEmail: initialEmail),
          );
        },
      ),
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
