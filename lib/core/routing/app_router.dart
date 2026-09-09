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
import '../../features/cart/presentation/pages/cart_page.dart';
import '../../features/cart/domain/repositories/cart_repository.dart';
import '../../features/checkout/domain/repositories/address_repository.dart';
import '../../features/checkout/domain/repositories/checkout_config_repository.dart';
import '../../features/checkout/domain/usecases/place_order_use_case.dart';
import '../../features/checkout/presentation/bloc/checkout_bloc.dart';
import '../../features/checkout/presentation/cubit/address_form_cubit.dart';
import '../../features/checkout/presentation/cubit/order_confirmation_cubit.dart';
import '../../features/checkout/presentation/pages/address_form_page.dart';
import '../../features/checkout/presentation/pages/checkout_page.dart';
import '../../features/checkout/presentation/pages/order_confirmation_page.dart';
import '../../features/home/domain/repositories/banner_repository.dart';
import '../../features/home/presentation/cubit/home_cubit.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/orders/domain/repositories/order_repository.dart';
import '../../features/orders/presentation/bloc/order_detail_bloc.dart';
import '../../features/orders/presentation/bloc/order_list_bloc.dart';
import '../../features/orders/presentation/pages/order_detail_page.dart';
import '../../features/orders/presentation/pages/orders_page.dart';
import '../../features/products/domain/repositories/product_repository.dart';
import '../../features/products/presentation/bloc/product_list_bloc.dart';
import '../../features/products/presentation/bloc/search_bloc.dart';
import '../../features/products/presentation/cubit/categories_cubit.dart';
import '../../features/products/presentation/cubit/product_detail_cubit.dart';
import '../../features/products/presentation/pages/categories_page.dart';
import '../../features/products/presentation/pages/product_detail_page.dart';
import '../../features/products/presentation/pages/product_list_page.dart';
import '../../features/products/presentation/pages/search_page.dart';
import '../../features/profile/domain/repositories/profile_repository.dart';
import '../../features/profile/presentation/cubit/profile_cubit.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/shell/presentation/pages/main_shell_page.dart';
import '../di/injector.dart';
import '../network/connectivity_observer.dart';
import 'app_routes.dart';
import 'auth_redirect.dart';
import 'go_router_refresh_stream.dart';

/// Builds the app [GoRouter].
///
/// [AuthBloc] drives redirects. While unknown, the URI is kept (splash is an
/// overlay in [VendoApp]). After resolve: login (with `from`) or home/restore.
GoRouter createAppRouter({
  required VoidCallback onToggleTheme,
  required AuthBloc authBloc,
}) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    refreshListenable: GoRouterRefreshStream(authBloc.stream),
    redirect: (context, state) {
      return resolveAuthRedirect(
        authState: authBloc.state,
        matchedLocation: state.matchedLocation,
        fromQuery: state.uri.queryParameters[AppRoutes.fromQueryParam],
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
          create: (_) =>
              LoginCubit(authRepository: injector.resolve<AuthRepository>()),
          child: const LoginPage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => BlocProvider(
          create: (_) =>
              RegisterCubit(authRepository: injector.resolve<AuthRepository>()),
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
                builder: (context, state) => BlocProvider(
                  create: (_) => HomeCubit(
                    productRepository: injector.resolve<ProductRepository>(),
                    bannerRepository: injector.resolve<BannerRepository>(),
                  )..load(),
                  child: const HomePage(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.categories,
                builder: (context, state) => BlocProvider(
                  create: (_) => CategoriesCubit(
                    productRepository: injector.resolve<ProductRepository>(),
                  )..load(),
                  child: const CategoriesPage(),
                ),
                routes: [
                  GoRoute(
                    path: ':categoryId',
                    builder: (context, state) {
                      final categoryId =
                          state.pathParameters['categoryId'] ?? '';
                      final extra = state.extra;
                      final categoryName = extra is String && extra.isNotEmpty
                          ? extra
                          : categoryId;
                      return BlocProvider(
                        create: (_) => ProductListBloc(
                          productRepository: injector
                              .resolve<ProductRepository>(),
                          categoryId: categoryId,
                        )..add(const ProductListEvent.started()),
                        child: ProductListPage(categoryName: categoryName),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.cart,
                builder: (context, state) => const CartPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.orders,
                builder: (context, state) => BlocProvider(
                  create: (_) => OrderListBloc(
                    orderRepository: injector.resolve<OrderRepository>(),
                  )..add(const OrderListEvent.started()),
                  child: const OrdersPage(),
                ),
                routes: [
                  GoRoute(
                    path: ':orderId',
                    builder: (context, state) {
                      final orderId = state.pathParameters['orderId'] ?? '';
                      return BlocProvider(
                        create: (_) => OrderDetailBloc(
                          orderRepository: injector.resolve<OrderRepository>(),
                          orderId: orderId,
                        )..add(const OrderDetailEvent.started()),
                        child: const OrderDetailPage(),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                builder: (context, state) => BlocProvider(
                  create: (_) => ProfileCubit(
                    profileRepository: injector.resolve<ProfileRepository>(),
                    authRepository: injector.resolve<AuthRepository>(),
                  )..load(),
                  child: ProfilePage(onToggleTheme: onToggleTheme),
                ),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.search,
        builder: (context, state) {
          final repo = injector.resolve<ProductRepository>();
          return MultiBlocProvider(
            providers: [
              BlocProvider(create: (_) => SearchBloc(productRepository: repo)),
              BlocProvider(
                create: (_) => CategoriesCubit(productRepository: repo)..load(),
              ),
            ],
            child: const SearchPage(),
          );
        },
      ),
      GoRoute(
        path: '${AppRoutes.productsPrefix}/:id',
        builder: (context, state) {
          final productId = state.pathParameters['id'] ?? '';
          return BlocProvider(
            create: (_) => ProductDetailCubit(
              productRepository: injector.resolve<ProductRepository>(),
              productId: productId,
            )..load(),
            child: const ProductDetailPage(),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.checkout,
        builder: (context, state) => BlocProvider(
          create: (_) => CheckoutBloc(
            addressRepository: injector.resolve<AddressRepository>(),
            checkoutConfigRepository: injector
                .resolve<CheckoutConfigRepository>(),
            placeOrderUseCase: injector.resolve<PlaceOrderUseCase>(),
            connectivityObserver: injector.resolve<ConnectivityObserver>(),
          )..add(const CheckoutEvent.started()),
          child: const CheckoutPage(),
        ),
        routes: [
          GoRoute(
            path: 'address',
            builder: (context, state) {
              final id = state.uri.queryParameters['id'];
              final addressId = (id == null || id.isEmpty) ? null : id;
              final name = context.read<AuthBloc>().state.maybeWhen(
                authenticated: (user, _) => user.displayName,
                orElse: () => null,
              );
              return BlocProvider(
                create: (_) => AddressFormCubit(
                  addressRepository: injector.resolve<AddressRepository>(),
                  addressId: addressId,
                  initialRecipientName: name,
                )..load(),
                child: const AddressFormPage(),
              );
            },
          ),
          GoRoute(
            path: 'success/:orderId',
            builder: (context, state) {
              final orderId = state.pathParameters['orderId'] ?? '';
              return BlocProvider(
                create: (_) => OrderConfirmationCubit(
                  orderRepository: injector.resolve<OrderRepository>(),
                  cartRepository: injector.resolve<CartRepository>(),
                  orderId: orderId,
                )..load(),
                child: const OrderConfirmationPage(),
              );
            },
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.themeGallery,
        builder: (context, state) =>
            ThemeGalleryPage(onToggleTheme: onToggleTheme),
      ),
    ],
  );
}
