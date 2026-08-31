import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../shared/theme/app_spacing.dart';
import '../../../../shared/widgets/app_buttons.dart';
import '../../../../shared/widgets/app_error_view.dart';
import '../../../../shared/widgets/app_loading_skeleton.dart';
import '../../../../shared/widgets/app_snackbar.dart';
import '../../domain/entities/address.dart';
import '../bloc/checkout_bloc.dart';
import '../widgets/address_select_card.dart';
import '../widgets/checkout_stepper.dart';

/// Checkout (7.1). Review/payment are stubs until later Phase 4 slices.
class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CheckoutBloc, CheckoutState>(
      listenWhen: (previous, current) {
        final prev = previous is CheckoutLoaded ? previous : null;
        final curr = current is CheckoutLoaded ? current : null;
        return curr?.actionFailure != null &&
            curr?.actionFailure != prev?.actionFailure;
      },
      listener: (context, state) {
        if (state is! CheckoutLoaded) return;
        final failure = state.actionFailure;
        if (failure == null) return;
        AppSnackBar.error(context, message: failure.message);
        context.read<CheckoutBloc>().add(
          const CheckoutEvent.actionFailureCleared(),
        );
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Checkout'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                if (context.canPop()) {
                  context.pop();
                } else {
                  context.go(AppRoutes.cart);
                }
              },
            ),
          ),
          body: state.when(
            loading: () => const _CheckoutSkeleton(),
            loaded: (addresses, selectedId, step, _) {
              return Column(
                children: [
                  CheckoutStepper(
                    current: step,
                    onAddressTap: () => context.read<CheckoutBloc>().add(
                      const CheckoutEvent.stepRequested(CheckoutStep.address),
                    ),
                  ),
                  Expanded(
                    child: step == CheckoutStep.address
                        ? _AddressStep(
                            addresses: addresses,
                            selectedId: selectedId,
                          )
                        : const _ReviewStub(),
                  ),
                ],
              );
            },
            error: (failure) => AppErrorView(
              message: failure.message,
              onRetry: () => context.read<CheckoutBloc>().add(
                const CheckoutEvent.started(),
              ),
            ),
          ),
          bottomNavigationBar: state.maybeWhen(
            loaded: (addresses, selectedId, step, _) {
              if (step != CheckoutStep.address) return null;
              return _ContinueBar(
                enabled: selectedId != null && addresses.isNotEmpty,
                onContinue: () => context.read<CheckoutBloc>().add(
                  const CheckoutEvent.continueRequested(),
                ),
              );
            },
            orElse: () => null,
          ),
        );
      },
    );
  }
}

class _AddressStep extends StatelessWidget {
  const _AddressStep({required this.addresses, required this.selectedId});

  final List<Address> addresses;
  final String? selectedId;

  @override
  Widget build(BuildContext context) {
    if (addresses.isEmpty) return const _EmptyAddresses();

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.marginMobile,
        AppSpacing.stackSm,
        AppSpacing.marginMobile,
        AppSpacing.stackLg,
      ),
      itemCount: addresses.length + 1,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.stackMd),
      itemBuilder: (context, index) {
        if (index == addresses.length) {
          return Align(
            alignment: Alignment.centerLeft,
            child: AppTextActionButton(
              label: '+ Add new address',
              onPressed: () => context.push(AppRoutes.checkoutAddress),
            ),
          );
        }
        final address = addresses[index];
        return AddressSelectCard(
          address: address,
          isSelected: address.id == selectedId,
          onSelected: () => context.read<CheckoutBloc>().add(
            CheckoutEvent.addressSelected(address.id),
          ),
          onEdit: () => context.push(AppRoutes.checkoutAddressEdit(address.id)),
        );
      },
    );
  }
}

class _EmptyAddresses extends StatelessWidget {
  const _EmptyAddresses();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.marginMobile),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.location_on_outlined,
              size: 72,
              color: colors.onSurfaceVariant,
            ),
            const SizedBox(height: AppSpacing.stackMd),
            Text(
              'No saved addresses',
              style: theme.textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.stackSm),
            Text(
              'Add an address to continue checkout.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.stackLg),
            AppPrimaryButton(
              label: 'Add address',
              onPressed: () => context.push(AppRoutes.checkoutAddress),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReviewStub extends StatelessWidget {
  const _ReviewStub();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.marginMobile),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.receipt_long_outlined,
              size: 72,
              color: colors.onSurfaceVariant,
            ),
            const SizedBox(height: AppSpacing.stackMd),
            Text(
              'Review lands in the next slice.',
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.stackLg),
            AppSecondaryButton(
              label: 'Back to address',
              onPressed: () => context.read<CheckoutBloc>().add(
                const CheckoutEvent.stepRequested(CheckoutStep.address),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ContinueBar extends StatelessWidget {
  const _ContinueBar({required this.enabled, required this.onContinue});

  final bool enabled;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: colors.surface,
      elevation: 8,
      shadowColor: colors.shadow.withValues(alpha: 0.2),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.marginMobile,
            AppSpacing.stackMd,
            AppSpacing.marginMobile,
            AppSpacing.stackSm,
          ),
          child: SizedBox(
            height: AppSpacing.minTouchTarget,
            width: double.infinity,
            child: AppPrimaryButton(
              label: 'Continue',
              onPressed: enabled ? onContinue : null,
            ),
          ),
        ),
      ),
    );
  }
}

class _CheckoutSkeleton extends StatelessWidget {
  const _CheckoutSkeleton();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(AppSpacing.marginMobile),
      child: Column(
        children: [
          AppBlockSkeleton(height: 48),
          SizedBox(height: AppSpacing.stackMd),
          AppBlockSkeleton(height: 120),
          SizedBox(height: AppSpacing.stackMd),
          AppBlockSkeleton(height: 120),
        ],
      ),
    );
  }
}
