import 'package:freezed_annotation/freezed_annotation.dart';

part 'order.freezed.dart';

enum OrderStatus { placed, confirmed, shipped, delivered, unknown }

/// Address frozen onto the order at pay time.
@freezed
sealed class OrderAddress with _$OrderAddress {
  const OrderAddress._();

  const factory OrderAddress({
    @Default('') String label,
    @Default('') String recipientName,
    @Default('') String phone,
    @Default('') String line1,
    String? line2,
    @Default('') String city,
    @Default('') String state,
    @Default('') String postalCode,
    @Default('') String country,
  }) = _OrderAddress;

  String get streetLine {
    final extra = line2?.trim();
    if (extra == null || extra.isEmpty) return line1.trim();
    return '${line1.trim()}, $extra';
  }

  String get localityLine {
    return [
      city.trim(),
      state.trim(),
      postalCode.trim(),
    ].where((part) => part.isNotEmpty).join(', ');
  }
}

/// Catalog snapshot for one line on an order.
@freezed
sealed class OrderLine with _$OrderLine {
  const OrderLine._();

  const factory OrderLine({
    required String productId,
    required String variantId,
    required String name,
    @Default('') String imageUrl,
    String? color,
    String? size,
    required int unitPriceCents,
    required int quantity,
  }) = _OrderLine;

  int get lineTotalCents => unitPriceCents * quantity;
}

/// Placed order — never a Firestore document.
@freezed
sealed class Order with _$Order {
  const factory Order({
    required String id,
    required String orderNumber,
    required String userId,
    @Default(OrderStatus.placed) OrderStatus status,
    @Default([]) List<OrderLine> items,
    required OrderAddress address,
    required int subtotalCents,
    required int shippingCents,
    required int taxCents,
    required int totalCents,
    required String paymentId,
    DateTime? createdAt,
  }) = _Order;
}
