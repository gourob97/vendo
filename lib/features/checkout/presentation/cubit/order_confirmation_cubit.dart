import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../../cart/domain/repositories/cart_repository.dart';
import '../../../orders/domain/entities/order.dart';
import '../../../orders/domain/repositories/order_repository.dart';

part 'order_confirmation_cubit.freezed.dart';
part 'order_confirmation_state.dart';

/// One-shot load of the order just placed (7.6).
class OrderConfirmationCubit extends Cubit<OrderConfirmationState> {
  OrderConfirmationCubit({
    required this.orderRepository,
    required this.cartRepository,
    required this.orderId,
  }) : super(const OrderConfirmationState.loading());

  final OrderRepository orderRepository;
  final CartRepository cartRepository;
  final String orderId;

  Future<void> load() async {
    if (orderId.isEmpty) {
      emit(
        const OrderConfirmationState.loaded(
          orderId: '',
          loadFailure: Failure.notFound('Order not found'),
        ),
      );
      return;
    }

    emit(const OrderConfirmationState.loading());
    await cartRepository.clearCart();
    if (isClosed) return;
    final result = await orderRepository.getById(orderId);
    if (isClosed) return;
    result.when(
      success: (order) => emit(
        OrderConfirmationState.loaded(orderId: orderId, order: order),
      ),
      failure: (failure) => emit(
        OrderConfirmationState.loaded(orderId: orderId, loadFailure: failure),
      ),
    );
  }
}
