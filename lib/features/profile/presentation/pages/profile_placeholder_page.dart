import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../shared/theme/app_spacing.dart';
import '../../../../shared/widgets/app_snackbar.dart';
import '../../../../shared/widgets/sign_out_confirm_dialog.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';

/// Phase 0 Profile tab — theme toggle, gallery, and Phase 1 sign-out.
class ProfilePlaceholderPage extends StatelessWidget {
  const ProfilePlaceholderPage({
    super.key,
    required this.onToggleTheme,
  });

  final VoidCallback onToggleTheme;

  Future<void> _onSignOut(BuildContext context) async {
    final confirmed = await showSignOutConfirmDialog(context);
    if (!confirmed || !context.mounted) return;
    context.read<AuthBloc>().add(const AuthEvent.signOutRequested());
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colors = Theme.of(context).colorScheme;

    return BlocListener<AuthBloc, AuthState>(
      listenWhen: (previous, current) {
        final previousError =
            previous.mapOrNull(authenticated: (s) => s.signOutError);
        final currentError =
            current.mapOrNull(authenticated: (s) => s.signOutError);
        return currentError != null && currentError != previousError;
      },
      listener: (context, state) {
        final message = state.mapOrNull(
          authenticated: (s) => s.signOutError?.message,
        );
        if (message != null) {
          AppSnackBar.error(context, message: message);
        }
      },
      child: Scaffold(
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
            ListTile(
              leading: Icon(Icons.logout, color: colors.error),
              title: Text(
                'Sign Out',
                style: TextStyle(color: colors.error),
              ),
              onTap: () => _onSignOut(context),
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
      ),
    );
  }
}
