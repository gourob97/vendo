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
import '../../domain/checkout_pricing.dart';
import '../../domain/entities/address.dart';
import '../../domain/entities/checkout_config.dart';
import '../bloc/checkout_bloc.dart';
import '../money_format.dart';
import '../widgets/address_select_card.dart';
import '../widgets/checkout_error_dialog.dart';
import '../widgets/checkout_stepper.dart';
import '../widgets/payment_step.dart';
import '../widgets/review_address_section.dart';
import '../widgets/review_line_item.dart';
import '../widgets/review_totals.dart';

/// Checkout stepper: address → review → payment (7.1–7.8).
class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CheckoutBloc, CheckoutState>(
      listenWhen: (previous, current) {
        final prev = previous is CheckoutLoaded ? previous : null;
        final curr = current is CheckoutLoaded ? current : null;
        if (curr == null) return false;
        final actionChanged =
            curr.actionFailure != null &&
            curr.actionFailure != prev?.actionFailure;
        final payFailed =
            curr.paymentFailure != null &&
            curr.paymentFailure != prev?.paymentFailure;
        final placed =
            curr.placedOrderId != null &&
            curr.placedOrderId != prev?.placedOrderId;
        return actionChanged || payFailed || placed;
      },
      listener: (context, state) async {
        if (state is! CheckoutLoaded) return;
        final orderId = state.placedOrderId;
        if (orderId != null && orderId.isNotEmpty) {
          context.go(AppRoutes.checkoutSuccess(orderId));
          return;
        }
        if (state.paymentFailure != null) {
          final retry = await showCheckoutErrorDialog(
            context,
            message: state.paymentFailure!.message,
          );
          if (!context.mounted) return;
          context.read<CheckoutBloc>().add(
            const CheckoutEvent.payFailureCleared(),
          );
          if (retry) {
            context.read<CheckoutBloc>().add(
              const CheckoutEvent.payRequested(),
            );
          } else {
            context.go(AppRoutes.cart);
          }
          return;
        }
        final failure = state.actionFailure;
        if (failure == null) return;
        AppSnackBar.error(context, message: failure.message);
        context.read<CheckoutBloc>().add(
          const CheckoutEvent.actionFailureCleared(),
        );
      },
      builder: (context, state) {
        final loaded = state is CheckoutLoaded ? state : null;
        return Scaffold(
          appBar: AppBar(
            title: const Text('Checkout'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: loaded?.isPlacingOrder == true
                  ? null
                  : () {
                      if (context.canPop()) {
                        context.pop();
                      } else {
                        context.go(AppRoutes.cart);
                      }
                    },
            ),
          ),
          body: Stack(
            children: [
              state.when(
                loading: () => const _CheckoutSkeleton(),
                loaded:
                    (
                      addresses,
                      config,
                      selectedId,
                      step,
                      _,
                      isOnline,
                      isPlacingOrder,
                      _,
                      _,
                    ) {
                      return Column(
                        children: [
                          CheckoutStepper(
                            current: step,
                            onAddressTap: isPlacingOrder
                                ? null
                                : () => context.read<CheckoutBloc>().add(
                                    const CheckoutEvent.stepRequested(
                                      CheckoutStep.address,
                                    ),
                                  ),
                            onReviewTap: isPlacingOrder
                                ? null
                                : () => context.read<CheckoutBloc>().add(
                                    const CheckoutEvent.stepRequested(
                                      CheckoutStep.review,
                                    ),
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
                              CheckoutStep.payment => PaymentStep(
                                isOnline: isOnline,
                                isPlacingOrder: isPlacingOrder,
                              ),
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
              if (loaded?.isPlacingOrder == true) const _PlacingOverlay(),
            ],
          ),
          bottomNavigationBar: loaded == null
              ? null
              : _CheckoutBottomBar(state: loaded),
        );
      },
    );
  }
}

class _PlacingOverlay extends StatelessWidget {
  const _PlacingOverlay();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return ColoredBox(
      color: colors.surface.withValues(alpha: 0.72),
      child: Center(
        child: Material(
          color: colors.surface,
          elevation: 4,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.stackLg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircularProgressIndicator(),
                const SizedBox(height: AppSpacing.stackMd),
                Text(
                  'Placing your order...',
                  style: theme.textTheme.titleMedium,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CheckoutBottomBar extends StatelessWidget {
  const _CheckoutBottomBar({required this.state});

  final CheckoutLoaded state;

  @override
  Widget build(BuildContext context) {
    if (state.step == CheckoutStep.address) {
      return _ContinueBar(
        label: 'Continue',
        enabled: state.selectedId != null && state.addresses.isNotEmpty,
        onContinue: () => context.read<CheckoutBloc>().add(
          const CheckoutEvent.continueRequested(),
        ),
      );
    }

    return BlocBuilder<CartBloc, CartState>(
      builder: (context, cartState) {
        final cart = cartState is CartLoaded ? cartState.cart : null;
        final hasItems = cart != null && cart.items.isNotEmpty;

        if (state.step == CheckoutStep.review) {
          return _ContinueBar(
            label: 'Continue to Payment',
            enabled: state.selectedId != null && hasItems,
            onContinue: () => context.read<CheckoutBloc>().add(
              const CheckoutEvent.continueRequested(),
            ),
          );
        }

        final total = cart == null
            ? 0
            : CheckoutPricing.totalCents(
                subtotalCents: cart.subtotalCents,
                config: state.config,
              );
        final canPay =
            state.isOnline &&
            !state.isPlacingOrder &&
            state.placedOrderId == null &&
            hasItems &&
            state.selectedId != null;
        return _ContinueBar(
          label: state.isPlacingOrder
              ? 'Processing...'
              : 'Pay ${formatUsdCents(total)}',
          enabled: canPay,
          isLoading: state.isPlacingOrder,
          onContinue: () => context.read<CheckoutBloc>().add(
            const CheckoutEvent.payRequested(),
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

class _ContinueBar extends StatelessWidget {
  const _ContinueBar({
    required this.label,
    required this.enabled,
    required this.onContinue,
    this.isLoading = false,
  });

  final String label;
  final bool enabled;
  final VoidCallback onContinue;
  final bool isLoading;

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
              isLoading: isLoading,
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
