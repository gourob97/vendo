part of 'order_list_bloc.dart';

@freezed
sealed class OrderListEvent with _$OrderListEvent {
  const factory OrderListEvent.started() = OrderListStarted;

  const factory OrderListEvent.loadMoreRequested() =
      OrderListLoadMoreRequested;

  const factory OrderListEvent.retried() = OrderListRetried;

  /// Reloads the first page without a full-screen loading state (8.6).
  const factory OrderListEvent.refreshRequested() = OrderListRefreshRequested;
}
