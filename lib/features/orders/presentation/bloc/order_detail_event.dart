part of 'order_detail_bloc.dart';

@freezed
sealed class OrderDetailEvent with _$OrderDetailEvent {
  const factory OrderDetailEvent.started() = OrderDetailStarted;

  const factory OrderDetailEvent.retried() = OrderDetailRetried;
}
