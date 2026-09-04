part of 'order_detail_bloc.dart';

@freezed
sealed class OrderDetailState with _$OrderDetailState {
  const factory OrderDetailState.loading() = OrderDetailLoading;

  const factory OrderDetailState.loaded(Order order) = OrderDetailLoaded;

  const factory OrderDetailState.error(Failure failure) = OrderDetailError;
}
