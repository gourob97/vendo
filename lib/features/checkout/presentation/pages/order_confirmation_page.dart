import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../shared/theme/app_radii.dart';
import '../../../../shared/theme/app_spacing.dart';
import '../../../../shared/widgets/app_buttons.dart';
import '../../../../shared/widgets/app_error_view.dart';
import '../../../../shared/widgets/app_loading_skeleton.dart';
import '../../../orders/domain/entities/order.dart';
import '../cubit/order_confirmation_cubit.dart';
import '../money_format.dart';

/// Success after mock pay (UI_SPECS 7.6).
class OrderConfirmationPage extends StatelessWidget {
  const OrderConfirmationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order confirmed'),
        automaticallyImplyLeading: false,
      ),
      body: BlocBuilder<OrderConfirmationCubit, OrderConfirmationState>(
        builder: (context, state) {
          return state.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(AppSpacing.marginMobile),
              child: Column(
                children: [
                  AppBlockSkeleton(height: 120),
                  SizedBox(height: AppSpacing.stackMd),
                  AppBlockSkeleton(height: 160),
                ],
              ),
            ),
            loaded: (orderId, order, loadFailure) => _ConfirmationBody(
              orderId: orderId,
              order: order,
              loadFailure: loadFailure,
              onRetry: () => context.read<OrderConfirmationCubit>().load(),
            ),
          );
        },
      ),
    );
  }
}

class _ConfirmationBody extends StatelessWidget {
  const _ConfirmationBody({
    required this.orderId,
    this.order,
    this.loadFailure,
    required this.onRetry,
  });

  final String orderId;
  final Order? order;
  final Failure? loadFailure;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final number = order?.orderNumber.isNotEmpty == true
        ? order!.orderNumber
        : (orderId.isEmpty ? '—' : orderId);

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.marginMobile),
      children: [
        const SizedBox(height: AppSpacing.stackLg),
        Icon(Icons.check_circle, size: 88, color: colors.secondary),
        const SizedBox(height: AppSpacing.stackMd),
        Text(
          'Order Confirmed!',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.stackSm),
        Text(
          'Order #$number',
          style: theme.textTheme.titleMedium?.copyWith(
            color: colors.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
        if (loadFailure != null) ...[
          const SizedBox(height: AppSpacing.stackLg),
          AppErrorView(
            title: "Couldn't load order details",
            message: loadFailure!.message,
            onRetry: onRetry,
          ),
        ] else if (order != null) ...[
          const SizedBox(height: AppSpacing.stackLg),
          _SummaryCard(order: order!),
        ],
        const SizedBox(height: AppSpacing.stackLg),
        AppPrimaryButton(
          label: 'View Order',
          onPressed: () {
            final id = order?.id.isNotEmpty == true ? order!.id : orderId;
            if (id.isEmpty) {
              context.go(AppRoutes.orders);
            } else {
              context.go(AppRoutes.order(id));
            }
          },
        ),
        const SizedBox(height: AppSpacing.stackMd),
        AppSecondaryButton(
          label: 'Continue Shopping',
          onPressed: () => context.go(AppRoutes.home),
        ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final itemCount = order.items.fold<int>(
      0,
      (sum, item) => sum + item.quantity,
    );

    return Material(
      color: colors.surfaceContainerLow,
      borderRadius: AppRadii.borderMd,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.stackMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              order.address.recipientName,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              order.address.streetLine,
              style: theme.textTheme.bodyMedium,
            ),
            Text(
              order.address.localityLine,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.stackMd),
            Row(
              children: [
                Text(
                  itemCount == 1 ? '1 item' : '$itemCount items',
                  style: theme.textTheme.bodyMedium,
                ),
                const Spacer(),
                Text(
                  formatUsdCents(order.totalCents),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
