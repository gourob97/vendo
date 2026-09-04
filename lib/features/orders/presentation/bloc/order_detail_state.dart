part of 'order_detail_bloc.dart';

@freezed
sealed class OrderDetailState with _$OrderDetailState {
  const factory OrderDetailState.loading() = OrderDetailLoading;

  /// [streamFailure] is set when the live watch fails after a successful load.
  const factory OrderDetailState.loaded(
    Order order, {
    Failure? streamFailure,
  }) = OrderDetailLoaded;

  const factory OrderDetailState.error(Failure failure) = OrderDetailError;
}
