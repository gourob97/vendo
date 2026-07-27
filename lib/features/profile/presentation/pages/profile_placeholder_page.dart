import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../shared/theme/app_spacing.dart';

/// Phase 0 Profile tab — also hosts theme toggle + theme gallery entry.
class ProfilePlaceholderPage extends StatelessWidget {
  const ProfilePlaceholderPage({
    super.key,
    required this.onToggleTheme,
  });

  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        children: [
          const SizedBox(height: AppSpacing.stackMd),
          ListTile(
            leading: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            title: Text(isDark ? 'Switch to light' : 'Switch to dark'),
            onTap: onToggleTheme,
          ),
          ListTile(
            leading: const Icon(Icons.palette_outlined),
            title: const Text('Theme gallery'),
            subtitle: const Text('Dev styleguide'),
            onTap: () => context.push(AppRoutes.themeGallery),
          ),
          const Padding(
            padding: EdgeInsets.all(AppSpacing.marginMobile),
            child: Text(
              'Profile / auth land in Phase 1 and Phase 7.',
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
