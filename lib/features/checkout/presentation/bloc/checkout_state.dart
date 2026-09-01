part of 'checkout_bloc.dart';

@freezed
sealed class CheckoutState with _$CheckoutState {
  const factory CheckoutState.loading() = CheckoutLoading;

  const factory CheckoutState.loaded({
    required List<Address> addresses,
    required CheckoutConfig config,
    String? selectedId,
    @Default(CheckoutStep.address) CheckoutStep step,
    Failure? actionFailure,
    @Default(true) bool isOnline,
    @Default(false) bool isPlacingOrder,
    String? placedOrderId,
    Failure? paymentFailure,
  }) = CheckoutLoaded;

  const factory CheckoutState.error(Failure failure) = CheckoutError;
}
