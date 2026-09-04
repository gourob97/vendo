import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../shared/theme/app_spacing.dart';
import '../../../../shared/widgets/app_error_view.dart';
import '../../../../shared/widgets/app_loading_skeleton.dart';
import '../../domain/entities/order.dart';
import '../bloc/order_list_bloc.dart';
import '../widgets/order_list_card.dart';

/// Paginated order history for the Orders tab (8.1).
class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Orders')),
      body: BlocBuilder<OrderListBloc, OrderListState>(
        builder: (context, state) {
          return state.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(AppSpacing.marginMobile),
              child: _OrdersListSkeleton(),
            ),
            loaded: (orders, nextCursor, isLoadingMore, loadMoreFailure) {
              if (orders.isEmpty) {
                return const _MinimalEmptyOrders();
              }
              return _OrdersList(
                orders: orders,
                hasMore: nextCursor != null,
                isLoadingMore: isLoadingMore,
                loadMoreFailure: loadMoreFailure,
              );
            },
            error: (failure) => AppErrorView(
              message: failure.message,
              onRetry: () => context.read<OrderListBloc>().add(
                const OrderListEvent.retried(),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _OrdersList extends StatelessWidget {
  const _OrdersList({
    required this.orders,
    required this.hasMore,
    required this.isLoadingMore,
    required this.loadMoreFailure,
  });

  final List<Order> orders;
  final bool hasMore;
  final bool isLoadingMore;
  final Failure? loadMoreFailure;

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (hasMore &&
            !isLoadingMore &&
            notification.metrics.extentAfter < 240) {
          context.read<OrderListBloc>().add(
            const OrderListEvent.loadMoreRequested(),
          );
        }
        return false;
      },
      child: ListView.separated(
        padding: const EdgeInsets.all(AppSpacing.marginMobile),
        itemCount:
            orders.length +
            (isLoadingMore || loadMoreFailure != null ? 1 : 0),
        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.stackMd),
        itemBuilder: (context, index) {
          if (index >= orders.length) {
            if (loadMoreFailure != null) {
              return TextButton(
                onPressed: () => context.read<OrderListBloc>().add(
                  const OrderListEvent.loadMoreRequested(),
                ),
                child: const Text('Retry'),
              );
            }
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: AppSpacing.stackMd),
              child: Center(child: CircularProgressIndicator()),
            );
          }

          final order = orders[index];
          return OrderListCard(
            order: order,
            onTap: () => context.push(AppRoutes.order(order.id)),
          );
        },
      ),
    );
  }
}

class _MinimalEmptyOrders extends StatelessWidget {
  const _MinimalEmptyOrders();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.marginMobile),
        child: Text(
          'No orders yet.',
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

class _OrdersListSkeleton extends StatelessWidget {
  const _OrdersListSkeleton();

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 4,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.stackMd),
      itemBuilder: (_, _) => const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppBlockSkeleton(height: 20, width: 140),
          SizedBox(height: AppSpacing.stackSm),
          AppBlockSkeleton(height: 14, width: 96),
          SizedBox(height: AppSpacing.stackMd),
          AppBlockSkeleton(height: 40),
          SizedBox(height: AppSpacing.stackMd),
          AppBlockSkeleton(height: 20, width: 72),
        ],
      ),
    );
  }
}
