import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../shared/theme/app_spacing.dart';
import '../../../../shared/widgets/app_snackbar.dart';
import '../../../../shared/widgets/sign_out_confirm_dialog.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../cubit/profile_cubit.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_hub_list.dart';

/// Profile tab — header (9.1) and navigation hub (9.5).
///
/// Hub and sign-out stay on screen during load/error so session chrome
/// is never gated on Firestore.
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key, required this.onToggleTheme});

  final VoidCallback onToggleTheme;

  Future<void> _onSignOut(BuildContext context) async {
    final confirmed = await showSignOutConfirmDialog(context);
    if (!confirmed || !context.mounted) return;
    context.read<AuthBloc>().add(const AuthEvent.signOutRequested());
  }

  void _comingSoon(BuildContext context) {
    AppSnackBar.success(context, message: 'Coming soon');
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colors = Theme.of(context).colorScheme;

    return BlocListener<AuthBloc, AuthState>(
      listenWhen: (previous, current) {
        final previousError = previous.mapOrNull(
          authenticated: (s) => s.signOutError,
        );
        final currentError = current.mapOrNull(
          authenticated: (s) => s.signOutError,
        );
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
        body: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            return ListView(
              padding: const EdgeInsets.only(
                top: AppSpacing.stackMd,
                bottom: AppSpacing.stackLg,
              ),
              children: [
                _ProfileHeaderSlot(
                  state: state,
                  onRetry: () => context.read<ProfileCubit>().load(),
                ),
                const SizedBox(height: AppSpacing.stackLg),
                ProfileHubList(
                  onOrders: () => context.go(AppRoutes.orders),
                  onWishlist: () => _comingSoon(context),
                  onAddresses: () => _comingSoon(context),
                  onSettings: () => _comingSoon(context),
                ),
                const SizedBox(height: AppSpacing.stackMd),
                ProfileGroupCard(
                  children: [
                    ListTile(
                      minTileHeight: 56,
                      leading: Icon(Icons.logout, color: colors.error),
                      title: Text(
                        'Sign Out',
                        style: TextStyle(color: colors.error),
                      ),
                      onTap: () => _onSignOut(context),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.stackMd),
                ProfileGroupCard(
                  children: [
                    ListTile(
                      minTileHeight: 56,
                      leading: Icon(
                        isDark ? Icons.light_mode : Icons.dark_mode,
                      ),
                      title: Text(
                        isDark ? 'Switch to light' : 'Switch to dark',
                      ),
                      onTap: onToggleTheme,
                    ),
                    Divider(
                      height: 1,
                      indent: 56,
                      color: colors.outlineVariant,
                    ),
                    ListTile(
                      minTileHeight: 56,
                      leading: const Icon(Icons.palette_outlined),
                      title: const Text('Theme gallery'),
                      subtitle: const Text('Dev styleguide'),
                      onTap: () => context.push(AppRoutes.themeGallery),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _ProfileHeaderSlot extends StatelessWidget {
  const _ProfileHeaderSlot({required this.state, required this.onRetry});

  final ProfileState state;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return state.when(
      loading: () => const SizedBox(
        height: ProfileHeader.avatarSize,
        child: Center(child: CircularProgressIndicator()),
      ),
      loaded: (profile, loadFailure) {
        return Column(
          children: [
            ProfileHeader(profile: profile),
            if (loadFailure != null) ...[
              const SizedBox(height: AppSpacing.stackMd),
              _ProfileLoadError(failure: loadFailure, onRetry: onRetry),
            ],
          ],
        );
      },
      error: (failure) => _ProfileLoadError(failure: failure, onRetry: onRetry),
    );
  }
}

class _ProfileLoadError extends StatelessWidget {
  const _ProfileLoadError({required this.failure, required this.onRetry});

  final Failure failure;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.marginMobile),
      child: Column(
        children: [
          Icon(Icons.warning_amber_rounded, color: colors.error),
          const SizedBox(height: AppSpacing.stackSm),
          Text(
            failure.message,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          TextButton(onPressed: onRetry, child: const Text('Try Again')),
        ],
      ),
    );
  }
}
