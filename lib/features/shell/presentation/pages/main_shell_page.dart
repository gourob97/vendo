import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../shared/theme/app_colors.dart';
import '../../../cart/presentation/bloc/cart_bloc.dart';

/// Bottom-nav shell — 5 tabs (UI_SPECS §17.1).
///
/// Native parallel: UITabBarController / NavigationBar + NavHost.
class MainShellPage extends StatelessWidget {
  const MainShellPage({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _onTap(int index) {
    navigationShell.goBranch(
      index,
      // Re-tap active tab pops to root of that branch.
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: BlocSelector<CartBloc, CartState, int>(
        selector: (state) => state.itemCount,
        builder: (context, count) {
          return NavigationBar(
            selectedIndex: navigationShell.currentIndex,
            onDestinationSelected: _onTap,
            destinations: [
              const NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'Home',
              ),
              const NavigationDestination(
                icon: Icon(Icons.grid_view_outlined),
                selectedIcon: Icon(Icons.grid_view),
                label: 'Categories',
              ),
              NavigationDestination(
                icon: _CartTabIcon(count: count, selected: false),
                selectedIcon: _CartTabIcon(count: count, selected: true),
                label: 'Cart',
              ),
              const NavigationDestination(
                icon: Icon(Icons.receipt_long_outlined),
                selectedIcon: Icon(Icons.receipt_long),
                label: 'Orders',
              ),
              const NavigationDestination(
                icon: Icon(Icons.person_outline),
                selectedIcon: Icon(Icons.person),
                label: 'Profile',
              ),
            ],
          );
        },
      ),
    );
  }
}

class _CartTabIcon extends StatelessWidget {
  const _CartTabIcon({required this.count, required this.selected});

  final int count;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final icon = Icon(
      selected ? Icons.shopping_bag : Icons.shopping_bag_outlined,
    );
    if (count <= 0) return icon;
    return Badge(
      backgroundColor: AppColors.cartBadge,
      label: Text(count > 99 ? '99+' : '$count'),
      child: icon,
    );
  }
}
