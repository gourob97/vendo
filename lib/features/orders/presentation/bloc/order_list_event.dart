part of 'order_list_bloc.dart';

@freezed
sealed class OrderListEvent with _$OrderListEvent {
  const factory OrderListEvent.started() = OrderListStarted;

  const factory OrderListEvent.loadMoreRequested() =
      OrderListLoadMoreRequested;

  const factory OrderListEvent.retried() = OrderListRetried;
}
