import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../shared/theme/app_spacing.dart';
import '../../../../shared/widgets/app_buttons.dart';
import '../../../../shared/widgets/app_error_view.dart';
import '../../../../shared/widgets/app_loading_skeleton.dart';
import '../../../../shared/widgets/app_snackbar.dart';
import '../../../cart/presentation/bloc/cart_bloc.dart';
import '../../domain/entities/address.dart';
import '../../domain/entities/checkout_config.dart';
import '../bloc/checkout_bloc.dart';
import '../widgets/address_select_card.dart';
import '../widgets/checkout_stepper.dart';
import '../widgets/review_address_section.dart';
import '../widgets/review_line_item.dart';
import '../widgets/review_totals.dart';

/// Checkout stepper: address (7.1) → review (7.3) → payment stub (7.4).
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
            loaded: (addresses, config, selectedId, step, _) {
              return Column(
                children: [
                  CheckoutStepper(
                    current: step,
                    onAddressTap: () => context.read<CheckoutBloc>().add(
                      const CheckoutEvent.stepRequested(CheckoutStep.address),
                    ),
                    onReviewTap: () => context.read<CheckoutBloc>().add(
                      const CheckoutEvent.stepRequested(CheckoutStep.review),
                    ),
                  ),
                  Expanded(
                    child: switch (step) {
                      CheckoutStep.address => _AddressStep(
                        addresses: addresses,
                        selectedId: selectedId,
                      ),
                      CheckoutStep.review => _ReviewStep(
                        addresses: addresses,
                        selectedId: selectedId,
                        config: config,
                      ),
                      CheckoutStep.payment => const _PaymentStub(),
                    },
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
            loaded: (addresses, _, selectedId, step, _) {
              return _CheckoutBottomBar(
                addresses: addresses,
                selectedId: selectedId,
                step: step,
              );
            },
            orElse: () => null,
          ),
        );
      },
    );
  }
}

class _CheckoutBottomBar extends StatelessWidget {
  const _CheckoutBottomBar({
    required this.addresses,
    required this.selectedId,
    required this.step,
  });

  final List<Address> addresses;
  final String? selectedId;
  final CheckoutStep step;

  @override
  Widget build(BuildContext context) {
    if (step == CheckoutStep.payment) return const SizedBox.shrink();

    if (step == CheckoutStep.address) {
      return _ContinueBar(
        label: 'Continue',
        enabled: selectedId != null && addresses.isNotEmpty,
        onContinue: () => context.read<CheckoutBloc>().add(
          const CheckoutEvent.continueRequested(),
        ),
      );
    }

    return BlocBuilder<CartBloc, CartState>(
      builder: (context, cartState) {
        final cart = cartState is CartLoaded ? cartState.cart : null;
        final hasItems = cart != null && cart.items.isNotEmpty;
        return _ContinueBar(
          label: 'Continue to Payment',
          enabled: selectedId != null && hasItems,
          onContinue: () => context.read<CheckoutBloc>().add(
            const CheckoutEvent.continueRequested(),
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

class _ReviewStep extends StatelessWidget {
  const _ReviewStep({
    required this.addresses,
    required this.selectedId,
    required this.config,
  });

  final List<Address> addresses;
  final String? selectedId;
  final CheckoutConfig config;

  @override
  Widget build(BuildContext context) {
    Address? selected;
    for (final item in addresses) {
      if (item.id == selectedId) {
        selected = item;
        break;
      }
    }
    if (selected == null) {
      return _ReviewMissingAddress(
        onBack: () => context.read<CheckoutBloc>().add(
          const CheckoutEvent.stepRequested(CheckoutStep.address),
        ),
      );
    }
    final Address address = selected;

    return BlocBuilder<CartBloc, CartState>(
      builder: (context, cartState) {
        return cartState.when(
          loading: () => const _CheckoutSkeleton(),
          loaded: (cart, _, _, _) {
            if (cart.items.isEmpty) {
              return _ReviewEmptyCart(
                onBackToCart: () => context.go(AppRoutes.cart),
              );
            }
            return ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.marginMobile,
                AppSpacing.stackSm,
                AppSpacing.marginMobile,
                AppSpacing.stackLg,
              ),
              children: [
                ReviewAddressSection(
                  address: address,
                  onEdit: () => context.read<CheckoutBloc>().add(
                    const CheckoutEvent.stepRequested(CheckoutStep.address),
                  ),
                ),
                const SizedBox(height: AppSpacing.stackLg),
                Text(
                  'Order Items',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSpacing.stackSm),
                for (final item in cart.items)
                  ReviewLineItem(
                    name: item.name,
                    imageUrl: item.imageUrl,
                    quantity: item.quantity,
                    unitPriceCents: item.unitPriceCents,
                    variantLabel: item.variantLabel,
                  ),
                const SizedBox(height: AppSpacing.stackLg),
                ReviewTotals(
                  subtotalCents: cart.subtotalCents,
                  config: config,
                ),
              ],
            );
          },
          error: (failure) => AppErrorView(
            message: failure.message,
            onRetry: () => context.read<CartBloc>().add(
              const CartEvent.started(),
            ),
          ),
        );
      },
    );
  }
}

class _ReviewMissingAddress extends StatelessWidget {
  const _ReviewMissingAddress({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.marginMobile),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Select an address to continue.',
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.stackLg),
            AppSecondaryButton(label: 'Back to address', onPressed: onBack),
          ],
        ),
      ),
    );
  }
}

class _ReviewEmptyCart extends StatelessWidget {
  const _ReviewEmptyCart({required this.onBackToCart});

  final VoidCallback onBackToCart;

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
              Icons.shopping_bag_outlined,
              size: 72,
              color: colors.onSurfaceVariant,
            ),
            const SizedBox(height: AppSpacing.stackMd),
            Text(
              'Your cart is empty',
              style: theme.textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.stackLg),
            AppPrimaryButton(label: 'Back to cart', onPressed: onBackToCart),
          ],
        ),
      ),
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

class _PaymentStub extends StatelessWidget {
  const _PaymentStub();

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
              Icons.credit_card_outlined,
              size: 72,
              color: colors.onSurfaceVariant,
            ),
            const SizedBox(height: AppSpacing.stackMd),
            Text(
              'Payment lands in the next slice.',
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.stackLg),
            AppSecondaryButton(
              label: 'Back to review',
              onPressed: () => context.read<CheckoutBloc>().add(
                const CheckoutEvent.stepRequested(CheckoutStep.review),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ContinueBar extends StatelessWidget {
  const _ContinueBar({
    required this.label,
    required this.enabled,
    required this.onContinue,
  });

  final String label;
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
              label: label,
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
