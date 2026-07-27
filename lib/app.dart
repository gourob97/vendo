import 'package:flutter/material.dart';

import 'core/routing/app_router.dart';
import 'shared/theme/app_theme.dart';

/// Root widget: owns [ThemeMode] and hosts [MaterialApp.router].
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
  late final _router = createAppRouter(onToggleTheme: _toggleThemeMode);

  void _toggleThemeMode() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Vendo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      routerConfig: _router,
    );
  }
}
