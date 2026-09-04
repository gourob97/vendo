import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/order.dart';
import '../../domain/repositories/order_repository.dart';

part 'order_list_bloc.freezed.dart';
part 'order_list_event.dart';
part 'order_list_state.dart';

/// Route-scoped order history list (8.1, 8.5, 8.6).
class OrderListBloc extends Bloc<OrderListEvent, OrderListState> {
  OrderListBloc({required this.orderRepository})
    : super(const OrderListState.loading()) {
    on<OrderListStarted>(_onStarted, transformer: restartable());
    on<OrderListRetried>(_onRetried, transformer: restartable());
    on<OrderListLoadMoreRequested>(_onLoadMore, transformer: droppable());
    on<OrderListRefreshRequested>(_onRefresh, transformer: restartable());
  }

  final OrderRepository orderRepository;

  /// Bumped on started / retried / refresh so in-flight load-more cannot
  /// overwrite a newer first-page result.
  int _generation = 0;

  Future<void> _onStarted(
    OrderListStarted event,
    Emitter<OrderListState> emit,
  ) async {
    final gen = ++_generation;
    emit(const OrderListState.loading());
    final result = await orderRepository.listMine();
    if (emit.isDone || gen != _generation) return;
    result.when(
      success: (page) => emit(
        OrderListState.loaded(
          orders: page.items,
          nextCursor: page.nextCursor,
        ),
      ),
      failure: (failure) => emit(OrderListState.error(failure)),
    );
  }

  Future<void> _onRetried(
    OrderListRetried event,
    Emitter<OrderListState> emit,
  ) {
    return _onStarted(const OrderListStarted(), emit);
  }

  Future<void> _onRefresh(
    OrderListRefreshRequested event,
    Emitter<OrderListState> emit,
  ) async {
    final current = state;
    if (current is! OrderListLoaded) return;

    final gen = ++_generation;
    emit(current.copyWith(isRefreshing: true, refreshFailure: null));
    final result = await orderRepository.listMine();
    if (emit.isDone || gen != _generation) return;
    result.when(
      success: (page) => emit(
        OrderListState.loaded(
          orders: page.items,
          nextCursor: page.nextCursor,
        ),
      ),
      failure: (failure) => emit(
        current.copyWith(isRefreshing: false, refreshFailure: failure),
      ),
    );
  }

  Future<void> _onLoadMore(
    OrderListLoadMoreRequested event,
    Emitter<OrderListState> emit,
  ) async {
    final current = state;
    if (current is! OrderListLoaded) return;
    final cursor = current.nextCursor;
    if (cursor == null || current.isLoadingMore) return;

    final gen = _generation;
    emit(current.copyWith(isLoadingMore: true, loadMoreFailure: null));
    final result = await orderRepository.listMine(startAfterId: cursor);
    if (emit.isDone || gen != _generation) return;
    result.when(
      success: (page) {
        final existingIds = {for (final o in current.orders) o.id};
        emit(
          OrderListState.loaded(
            orders: [
              ...current.orders,
              for (final order in page.items)
                if (!existingIds.contains(order.id)) order,
            ],
            nextCursor: page.nextCursor,
          ),
        );
      },
      failure: (failure) => emit(
        current.copyWith(isLoadingMore: false, loadMoreFailure: failure),
      ),
    );
  }
}
