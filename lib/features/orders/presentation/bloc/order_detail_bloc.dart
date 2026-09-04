import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/order.dart';
import '../../domain/repositories/order_repository.dart';

part 'order_detail_bloc.freezed.dart';
part 'order_detail_event.dart';
part 'order_detail_state.dart';

/// Route-scoped order detail with live status (8.2 / 8.3).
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
    await emit.forEach(
      orderRepository.watchOrder(orderId),
      onData: (result) => result.when(
        success: (order) => OrderDetailState.loaded(order),
        failure: (failure) {
          final previous = state;
          if (previous is OrderDetailLoaded) {
            return OrderDetailState.loaded(
              previous.order,
              streamFailure: failure,
            );
          }
          return OrderDetailState.error(failure);
        },
      ),
      onError: (_, _) {
        final previous = state;
        if (previous is OrderDetailLoaded) {
          return OrderDetailState.loaded(
            previous.order,
            streamFailure: const Failure.unknown(),
          );
        }
        return const OrderDetailState.error(Failure.unknown());
      },
    );
  }

  Future<void> _onRetried(
    OrderDetailRetried event,
    Emitter<OrderDetailState> emit,
  ) {
    return _onStarted(const OrderDetailStarted(), emit);
  }
}
