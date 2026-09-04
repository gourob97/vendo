part of 'order_list_bloc.dart';

@freezed
sealed class OrderListState with _$OrderListState {
  const factory OrderListState.loading() = OrderListLoading;

  const factory OrderListState.loaded({
    required List<Order> orders,
    String? nextCursor,
    @Default(false) bool isLoadingMore,
    Failure? loadMoreFailure,
    @Default(false) bool isRefreshing,
    Failure? refreshFailure,
  }) = OrderListLoaded;

  const factory OrderListState.error(Failure failure) = OrderListError;
}
