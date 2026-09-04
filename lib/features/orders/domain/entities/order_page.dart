import 'package:freezed_annotation/freezed_annotation.dart';

import 'order.dart';

part 'order_page.freezed.dart';

/// One orders-history page — [nextCursor] is the last order id, or null if no more.
@freezed
sealed class OrderPage with _$OrderPage {
  const factory OrderPage({
    required List<Order> items,
    String? nextCursor,
  }) = _OrderPage;
}
