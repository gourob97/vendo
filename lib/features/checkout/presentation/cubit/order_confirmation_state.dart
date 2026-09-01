part of 'order_confirmation_cubit.dart';

@freezed
sealed class OrderConfirmationState with _$OrderConfirmationState {
  const factory OrderConfirmationState.loading() = OrderConfirmationLoading;

  const factory OrderConfirmationState.loaded({
    required String orderId,
    Order? order,
    Failure? loadFailure,
  }) = OrderConfirmationLoaded;
}
