import '../../domain/entities/order.dart';
import '../models/order_dto.dart';

abstract final class OrderMapper {
  static Order toEntity(OrderDto dto) {
    return Order(
      id: dto.id,
      orderNumber: dto.orderNumber,
      userId: dto.userId,
      status: _statusFromString(dto.status),
      items: [for (final item in dto.items) _toLine(item)],
      address: _toAddress(dto.address),
      subtotalCents: dto.subtotalCents,
      shippingCents: dto.shippingCents,
      taxCents: dto.taxCents,
      totalCents: dto.totalCents,
      paymentId: dto.paymentId,
      createdAt: dto.createdAt,
    );
  }

  static OrderDto toDto(Order order) {
    return OrderDto(
      id: order.id,
      orderNumber: order.orderNumber,
      userId: order.userId,
      status: _statusToString(order.status),
      items: [for (final item in order.items) _toLineDto(item)],
      address: _toAddressDto(order.address),
      subtotalCents: order.subtotalCents,
      shippingCents: order.shippingCents,
      taxCents: order.taxCents,
      totalCents: order.totalCents,
      paymentId: order.paymentId,
      createdAt: order.createdAt,
    );
  }

  static OrderLine _toLine(OrderLineDto dto) {
    return OrderLine(
      productId: dto.productId,
      variantId: dto.variantId,
      name: dto.name,
      imageUrl: dto.imageUrl,
      color: dto.color,
      size: dto.size,
      unitPriceCents: dto.unitPriceCents,
      quantity: dto.quantity,
    );
  }

  static OrderLineDto _toLineDto(OrderLine line) {
    return OrderLineDto(
      productId: line.productId,
      variantId: line.variantId,
      name: line.name,
      imageUrl: line.imageUrl,
      color: line.color,
      size: line.size,
      unitPriceCents: line.unitPriceCents,
      quantity: line.quantity,
    );
  }

  static OrderAddress _toAddress(OrderAddressDto dto) {
    return OrderAddress(
      label: dto.label,
      recipientName: dto.recipientName,
      phone: dto.phone,
      line1: dto.line1,
      line2: dto.line2,
      city: dto.city,
      state: dto.state,
      postalCode: dto.postalCode,
      country: dto.country,
    );
  }

  static OrderAddressDto _toAddressDto(OrderAddress address) {
    return OrderAddressDto(
      label: address.label,
      recipientName: address.recipientName,
      phone: address.phone,
      line1: address.line1,
      line2: address.line2,
      city: address.city,
      state: address.state,
      postalCode: address.postalCode,
      country: address.country,
    );
  }

  static OrderStatus _statusFromString(String raw) {
    return switch (raw) {
      'placed' => OrderStatus.placed,
      'confirmed' => OrderStatus.confirmed,
      'shipped' => OrderStatus.shipped,
      'delivered' => OrderStatus.delivered,
      _ => OrderStatus.unknown,
    };
  }

  static String _statusToString(OrderStatus status) {
    return switch (status) {
      OrderStatus.placed => 'placed',
      OrderStatus.confirmed => 'confirmed',
      OrderStatus.shipped => 'shipped',
      OrderStatus.delivered => 'delivered',
      OrderStatus.unknown => 'unknown',
    };
  }
}
