import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'core/di/injector.dart';
import 'core/routing/app_router.dart';
import 'core/routing/app_routes.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/pages/splash_page.dart';
import 'features/cart/domain/repositories/cart_repository.dart';
import 'features/cart/presentation/bloc/cart_bloc.dart';
import 'shared/theme/app_theme.dart';

/// Root widget: owns [ThemeMode], app-scoped blocs, and [MaterialApp.router].
///
/// Stateful because the light/dark toggle needs local mutable state —
/// like a ViewController / Compose `remember { mutableStateOf(...) }`.
class VendoApp extends StatefulWidget {
  const VendoApp({super.key});

  @override
  State<VendoApp> createState() => _VendoAppState();
}

class _VendoAppState extends State<VendoApp> {
  ThemeMode _themeMode = ThemeMode.light;
  late final AuthBloc _authBloc;
  late final CartBloc _cartBloc;
  late final GoRouter _router;
  final GlobalKey<ScaffoldMessengerState> _messengerKey =
      GlobalKey<ScaffoldMessengerState>();
  late String _routeLocation;

  @override
  void initState() {
    super.initState();
    _authBloc = AuthBloc(authRepository: injector.resolve<AuthRepository>())
      ..add(const AuthEvent.started());
    _cartBloc = CartBloc(cartRepository: injector.resolve<CartRepository>())
      ..add(const CartEvent.started());
    _router = createAppRouter(
      onToggleTheme: _toggleThemeMode,
      authBloc: _authBloc,
    );
    // Router state is empty until the first frame; match createAppRouter.
    _routeLocation = AppRoutes.splash;
    _router.routerDelegate.addListener(_clearSnackBarOnRouteChange);
  }

  @override
  void dispose() {
    _router.routerDelegate.removeListener(_clearSnackBarOnRouteChange);
    _cartBloc.close();
    _authBloc.close();
    super.dispose();
  }

  /// SnackBars live on the root messenger, so they otherwise follow the user
  /// onto the next screen (e.g. cart Undo on product detail).
  void _clearSnackBarOnRouteChange() {
    if (_router.routerDelegate.currentConfiguration.isEmpty) return;
    final location = _router.state.matchedLocation;
    if (location == _routeLocation) return;
    _routeLocation = location;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _messengerKey.currentState?.removeCurrentSnackBar();
    });
  }

  void _toggleThemeMode() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _authBloc),
        BlocProvider.value(value: _cartBloc),
      ],
      child: MaterialApp.router(
        title: 'Vendo',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: _themeMode,
        scaffoldMessengerKey: _messengerKey,
        routerConfig: _router,
        builder: (context, child) {
          return BlocBuilder<AuthBloc, AuthState>(
            buildWhen: (previous, current) =>
                previous is AuthUnknown || current is AuthUnknown,
            builder: (context, state) {
              return state.maybeWhen(
                unknown: () => const SplashPage(),
                orElse: () => child ?? const SizedBox.shrink(),
              );
            },
          );
        },
      ),
    );
  }
}
