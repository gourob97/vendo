import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../shared/theme/app_spacing.dart';
import '../../../../shared/widgets/app_error_view.dart';
import '../../../../shared/widgets/app_loading_skeleton.dart';
import '../../../../shared/widgets/app_snackbar.dart';
import '../../domain/entities/order.dart';
import '../bloc/order_detail_bloc.dart';
import '../widgets/order_detail_line_item.dart';
import '../widgets/order_status_badge.dart';
import '../widgets/order_status_timeline.dart';

/// Full order detail by ID with live status stream (8.2–8.4).
class OrderDetailPage extends StatelessWidget {
  const OrderDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Details'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go(AppRoutes.orders);
            }
          },
        ),
      ),
      body: BlocConsumer<OrderDetailBloc, OrderDetailState>(
        listenWhen: (previous, current) {
          final prev = previous is OrderDetailLoaded ? previous : null;
          final curr = current is OrderDetailLoaded ? current : null;
          if (curr?.streamFailure == null) return false;
          return curr!.streamFailure != prev?.streamFailure;
        },
        listener: (context, state) {
          if (state is! OrderDetailLoaded) return;
          final failure = state.streamFailure;
          if (failure != null) {
            AppSnackBar.error(context, message: failure.message);
          }
        },
        builder: (context, state) {
          return state.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(AppSpacing.marginMobile),
              child: Column(
                children: [
                  AppBlockSkeleton(height: 72),
                  SizedBox(height: AppSpacing.stackMd),
                  AppBlockSkeleton(height: 160),
                  SizedBox(height: AppSpacing.stackMd),
                  AppBlockSkeleton(height: 120),
                  SizedBox(height: AppSpacing.stackMd),
                  AppBlockSkeleton(height: 140),
                ],
              ),
            ),
            loaded: (order, _) => _OrderDetailBody(order: order),
            error: (failure) => AppErrorView(
              title: "Couldn't load order",
              message: failure.message,
              onRetry: () => context.read<OrderDetailBloc>().add(
                const OrderDetailEvent.retried(),
              ),
            ),
          );
        },
      ),
    );
  }
}


class _OrderDetailBody extends StatefulWidget {
  const _OrderDetailBody({required this.order});

  final Order order;

  @override
  State<_OrderDetailBody> createState() => _OrderDetailBodyState();
}

class _OrderDetailBodyState extends State<_OrderDetailBody> {
  OrderStatus? _previousStatus;
  bool _pulseBadge = false;
  bool _showUpdatedJustNow = false;
  Timer? _updateHintTimer;

  @override
  void initState() {
    super.initState();
    _previousStatus = widget.order.status;
  }

  @override
  void didUpdateWidget(covariant _OrderDetailBody oldWidget) {
    super.didUpdateWidget(oldWidget);
    final next = widget.order.status;
    final prev = _previousStatus;
    if (prev != null && prev != next) {
      _updateHintTimer?.cancel();
      setState(() {
        _pulseBadge = true;
        _showUpdatedJustNow = true;
      });
      _updateHintTimer = Timer(const Duration(milliseconds: 2500), () {
        if (!mounted) return;
        setState(() {
          _pulseBadge = false;
          _showUpdatedJustNow = false;
        });
      });
    }
    _previousStatus = next;
  }

  @override
  void dispose() {
    _updateHintTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final order = widget.order;
    final dateLabel = _formatOrderDate(order.createdAt);

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.marginMobile),
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    order.orderNumber,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (dateLabel != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      dateLabel,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            OrderStatusBadge(status: order.status, pulse: _pulseBadge),
          ],
        ),
        const SizedBox(height: AppSpacing.stackLg),
        OrderStatusTimeline(status: order.status),
        if (_showUpdatedJustNow) ...[
          const SizedBox(height: AppSpacing.stackSm),
          Text(
            'Updated just now',
            style: theme.textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.stackLg),
        Text(
          'Items',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: AppSpacing.stackSm),
        for (final line in order.items) OrderDetailLineItem(line: line),
        const SizedBox(height: AppSpacing.stackLg),
        Text(
          'Shipping Address',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: AppSpacing.stackMd),
        _AddressBlock(address: order.address),
        const SizedBox(height: AppSpacing.stackLg),
        Text(
          'Payment Summary',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: AppSpacing.stackMd),
        _PaymentSummary(order: order),
        const SizedBox(height: AppSpacing.stackLg),
      ],
    );
  }
}

class _AddressBlock extends StatelessWidget {
  const _AddressBlock({required this.address});

  final OrderAddress address;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final phone = address.phone.trim();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (address.recipientName.trim().isNotEmpty)
          Text(
            address.recipientName.trim(),
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        if (address.streetLine.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(address.streetLine, style: theme.textTheme.bodyMedium),
        ],
        if (address.localityLine.isNotEmpty)
          Text(
            address.localityLine,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        if (address.country.trim().isNotEmpty)
          Text(
            address.country.trim(),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        if (phone.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.stackSm),
          Text(
            phone,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }
}

class _PaymentSummary extends StatelessWidget {
  const _PaymentSummary({required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final rowStyle = theme.textTheme.bodyLarge;

    return Column(
      children: [
        _MoneyRow(
          label: 'Subtotal',
          value: _formatUsdCents(order.subtotalCents),
          style: rowStyle,
        ),
        const SizedBox(height: AppSpacing.stackSm),
        _MoneyRow(
          label: 'Shipping',
          value: _formatUsdCents(order.shippingCents),
          style: rowStyle,
        ),
        const SizedBox(height: AppSpacing.stackSm),
        _MoneyRow(
          label: 'Tax',
          value: _formatUsdCents(order.taxCents),
          style: rowStyle,
        ),
        const SizedBox(height: AppSpacing.stackMd),
        Divider(color: colors.outlineVariant),
        const SizedBox(height: AppSpacing.stackMd),
        _MoneyRow(
          label: 'Total',
          value: _formatUsdCents(order.totalCents),
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _MoneyRow extends StatelessWidget {
  const _MoneyRow({
    required this.label,
    required this.value,
    this.style,
  });

  final String label;
  final String value;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(label, style: style)),
        Text(value, style: style),
      ],
    );
  }
}

String? _formatOrderDate(DateTime? value) {
  if (value == null) return null;
  final local = value.toLocal();
  final y = local.year.toString().padLeft(4, '0');
  final m = local.month.toString().padLeft(2, '0');
  final d = local.day.toString().padLeft(2, '0');
  return '$y-$m-$d';
}

String _formatUsdCents(int cents) {
  final sign = cents < 0 ? '-' : '';
  final abs = cents.abs();
  return '$sign\$${abs ~/ 100}.${(abs % 100).toString().padLeft(2, '0')}';
}
