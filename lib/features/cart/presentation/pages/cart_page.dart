import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../shared/theme/app_spacing.dart';
import '../../../../shared/widgets/app_buttons.dart';
import '../../../../shared/widgets/app_error_view.dart';
import '../../../../shared/widgets/app_loading_skeleton.dart';
import '../../../../shared/widgets/app_snackbar.dart';
import '../bloc/cart_bloc.dart';
import '../widgets/cart_line_item.dart';
import '../widgets/cart_summary_bar.dart';

/// Cart tab (6.1–6.7). Uses app-scoped [CartBloc].
class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CartBloc, CartState>(
      listenWhen: (previous, current) {
        if (!_isCartRoute(context)) return false;
        final prev = previous is CartLoaded ? previous : null;
        final curr = current is CartLoaded ? current : null;
        if (curr == null) return false;
        final failureChanged =
            curr.actionFailure != null &&
            curr.actionFailure != prev?.actionFailure;
        final removed =
            curr.removeSuccessSignal != (prev?.removeSuccessSignal ?? 0) &&
            curr.removeSuccessSignal > 0;
        return failureChanged || removed;
      },
      listener: (context, state) {
        if (state is! CartLoaded) return;
        final failure = state.actionFailure;
        if (failure != null) {
          AppSnackBar.error(context, message: failure.message);
          context.read<CartBloc>().add(const CartEvent.actionFailureCleared());
          return;
        }
        AppSnackBar.undo(
          context,
          message: 'Item removed',
          actionLabel: 'Undo',
          onAction: () => context.read<CartBloc>().add(
            const CartEvent.undoRemoveRequested(),
          ),
        );
      },
      builder: (context, state) {
        final loaded = state is CartLoaded ? state : null;
        final count = loaded?.cart.itemCount ?? 0;
        final title = count > 0 ? 'My Cart ($count)' : 'My Cart';

        return Scaffold(
          appBar: AppBar(title: Text(title)),
          body: state.when(
            loading: () => const _CartSkeleton(),
            loaded: (cart, _, _, _) {
              if (cart.items.isEmpty) return const _CartEmptyView();
              return ListView.separated(
                padding: const EdgeInsets.only(bottom: AppSpacing.stackMd),
                itemCount: cart.items.length,
                separatorBuilder: (_, _) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final item = cart.items[index];
                  return CartLineItem(
                    item: item,
                    onIncrement: () => context.read<CartBloc>().add(
                      CartEvent.quantityChanged(
                        lineId: item.id,
                        quantity: item.quantity + 1,
                      ),
                    ),
                    onDecrement: () => context.read<CartBloc>().add(
                      CartEvent.quantityChanged(
                        lineId: item.id,
                        quantity: item.quantity - 1,
                      ),
                    ),
                    onRemove: () => context.read<CartBloc>().add(
                      CartEvent.itemRemoved(item.id),
                    ),
                  );
                },
              );
            },
            error: (failure) => AppErrorView(
              message: failure.message,
              onRetry: () => context.read<CartBloc>().add(
                const CartEvent.started(),
              ),
            ),
          ),
          bottomNavigationBar: loaded == null || loaded.cart.items.isEmpty
              ? null
              : CartSummaryBar(
                  itemCount: loaded.cart.itemCount,
                  subtotalCents: loaded.cart.subtotalCents,
                  onCheckout: () => context.push(AppRoutes.checkout),
                ),
        );
      },
    );
  }
}

bool _isCartRoute(BuildContext context) {
  return GoRouterState.of(context).matchedLocation == AppRoutes.cart;
}

class _CartEmptyView extends StatelessWidget {
  const _CartEmptyView();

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
            const SizedBox(height: AppSpacing.stackSm),
            Text(
              "Looks like you haven't added anything yet.",
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.stackLg),
            AppPrimaryButton(
              label: 'Start Shopping',
              onPressed: () => context.go(AppRoutes.home),
            ),
          ],
        ),
      ),
    );
  }
}

class _CartSkeleton extends StatelessWidget {
  const _CartSkeleton();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(AppSpacing.marginMobile),
      child: Column(
        children: [
          AppBlockSkeleton(height: 72),
          SizedBox(height: AppSpacing.stackMd),
          AppBlockSkeleton(height: 72),
          SizedBox(height: AppSpacing.stackMd),
          AppBlockSkeleton(height: 72),
        ],
      ),
    );
  }
}
