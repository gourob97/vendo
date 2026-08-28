import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'core/di/injector.dart';
import 'core/routing/app_router.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/pages/splash_page.dart';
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
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _authBloc = AuthBloc(
      authRepository: injector.resolve<AuthRepository>(),
    )..add(const AuthEvent.started());
    _router = createAppRouter(
      onToggleTheme: _toggleThemeMode,
      authBloc: _authBloc,
    );
  }

  @override
  void dispose() {
    _authBloc.close();
    super.dispose();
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
    return BlocProvider.value(
      value: _authBloc,
      child: MaterialApp.router(
        title: 'Vendo',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: _themeMode,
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
