import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../shared/theme/app_spacing.dart';
import '../../../../shared/widgets/app_buttons.dart';
import '../../../../shared/widgets/app_error_view.dart';
import '../../../../shared/widgets/app_loading_skeleton.dart';
import '../../../../shared/widgets/app_snackbar.dart';
import '../../domain/entities/order.dart';
import '../bloc/order_list_bloc.dart';
import '../widgets/order_list_card.dart';

/// Paginated order history for the Orders tab (8.1, 8.5, 8.6).
class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Orders')),
      body: BlocConsumer<OrderListBloc, OrderListState>(
        listenWhen: (previous, current) {
          final prev = previous is OrderListLoaded ? previous : null;
          final curr = current is OrderListLoaded ? current : null;
          if (curr == null) return false;
          return curr.refreshFailure != null &&
              curr.refreshFailure != prev?.refreshFailure;
        },
        listener: (context, state) {
          if (state is! OrderListLoaded) return;
          final failure = state.refreshFailure;
          if (failure != null) {
            AppSnackBar.error(context, message: failure.message);
          }
        },
        builder: (context, state) {
          return state.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(AppSpacing.marginMobile),
              child: _OrdersListSkeleton(),
            ),
            loaded: (
              orders,
              nextCursor,
              isLoadingMore,
              loadMoreFailure,
              _,
              __,
            ) {
              return RefreshIndicator(
                onRefresh: () => _refreshOrders(context),
                child: orders.isEmpty
                    ? const _EmptyOrdersScrollView()
                    : _OrdersList(
                        orders: orders,
                        hasMore: nextCursor != null,
                        isLoadingMore: isLoadingMore,
                        loadMoreFailure: loadMoreFailure,
                      ),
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

Future<void> _refreshOrders(BuildContext context) async {
  final bloc = context.read<OrderListBloc>();
  bloc.add(const OrderListEvent.refreshRequested());
  await bloc.stream.firstWhere(
    (state) => state is OrderListLoaded && !state.isRefreshing,
  );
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
            loadMoreFailure == null &&
            notification.metrics.extentAfter < 240) {
          context.read<OrderListBloc>().add(
            const OrderListEvent.loadMoreRequested(),
          );
        }
        return false;
      },
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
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

/// Scrollable empty shell so pull-to-refresh works with no orders (8.5, 8.6).
class _EmptyOrdersScrollView extends StatelessWidget {
  const _EmptyOrdersScrollView();

  @override
  Widget build(BuildContext context) {
    return const CustomScrollView(
      physics: AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: _EmptyOrders(),
        ),
      ],
    );
  }
}

class _EmptyOrders extends StatelessWidget {
  const _EmptyOrders();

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
              Icons.inventory_2_outlined,
              size: 72,
              color: colors.onSurfaceVariant,
            ),
            const SizedBox(height: AppSpacing.stackMd),
            Text(
              'No orders yet',
              style: theme.textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.stackSm),
            Text(
              'When you place an order, it will appear here.',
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
