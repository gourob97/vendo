import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/order.dart';
import '../../domain/repositories/order_repository.dart';

part 'order_detail_bloc.freezed.dart';
part 'order_detail_event.dart';
part 'order_detail_state.dart';

/// Route-scoped order detail (8.2). One-shot [getById] for now;
/// 8.3 will subscribe via [OrderRepository] stream.
class OrderDetailBloc extends Bloc<OrderDetailEvent, OrderDetailState> {
  OrderDetailBloc({
    required this.orderRepository,
    required this.orderId,
  }) : super(const OrderDetailState.loading()) {
    on<OrderDetailStarted>(_onStarted, transformer: restartable());
    on<OrderDetailRetried>(_onRetried, transformer: restartable());
  }

  final OrderRepository orderRepository;
  final String orderId;

  Future<void> _onStarted(
    OrderDetailStarted event,
    Emitter<OrderDetailState> emit,
  ) async {
    if (orderId.isEmpty) {
      emit(
        const OrderDetailState.error(Failure.notFound('Order not found')),
      );
      return;
    }

    emit(const OrderDetailState.loading());
    final result = await orderRepository.getById(orderId);
    if (emit.isDone) return;
    result.when(
      success: (order) => emit(OrderDetailState.loaded(order)),
      failure: (failure) => emit(OrderDetailState.error(failure)),
    );
  }

  Future<void> _onRetried(
    OrderDetailRetried event,
    Emitter<OrderDetailState> emit,
  ) {
    return _onStarted(const OrderDetailStarted(), emit);
  }
}
