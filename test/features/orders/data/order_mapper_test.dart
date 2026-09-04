import 'package:flutter_test/flutter_test.dart';
import 'package:vendo/features/orders/data/mappers/order_mapper.dart';
import 'package:vendo/features/orders/data/models/order_dto.dart';
import 'package:vendo/features/orders/domain/entities/order.dart';

void main() {
  final createdAt = DateTime.utc(2026, 9, 1, 12);

  const line = OrderLineDto(
    productId: 'p1',
    variantId: 'v1',
    name: 'Headphones',
    imageUrl: 'https://img/a.jpg',
    color: 'Black',
    unitPriceCents: 12900,
    quantity: 2,
  );

  final dto = OrderDto(
    id: 'oid',
    orderNumber: 'ORD-20260901-OID1',
    userId: 'u1',
    status: 'placed',
    items: const [line],
    address: const OrderAddressDto(
      recipientName: 'Ada',
      phone: '017',
      line1: 'House 12',
      city: 'Dhaka',
      state: 'Dhaka',
      postalCode: '1205',
      country: 'Bangladesh',
    ),
    subtotalCents: 25800,
    shippingCents: 500,
    taxCents: 1290,
    totalCents: 27590,
    paymentId: 'pay_1',
    createdAt: createdAt,
  );

  test('toEntity maps money, items, and address', () {
    final order = OrderMapper.toEntity(dto);
    expect(order.id, 'oid');
    expect(order.orderNumber, 'ORD-20260901-OID1');
    expect(order.status, OrderStatus.placed);
    expect(order.items.single.lineTotalCents, 25800);
    expect(order.address.recipientName, 'Ada');
    expect(order.totalCents, 27590);
    expect(order.createdAt, createdAt);
  });

  test('round trip dto → entity → dto', () {
    final back = OrderMapper.toDto(OrderMapper.toEntity(dto));
    expect(back.id, dto.id);
    expect(back.orderNumber, dto.orderNumber);
    expect(back.items.single.name, 'Headphones');
    expect(back.address.city, 'Dhaka');
  });

  test('unknown status string maps to OrderStatus.unknown', () {
    final order = OrderMapper.toEntity(
      OrderDto(
        id: dto.id,
        orderNumber: dto.orderNumber,
        userId: dto.userId,
        status: 'shiping',
        items: dto.items,
        address: dto.address,
        subtotalCents: dto.subtotalCents,
        shippingCents: dto.shippingCents,
        taxCents: dto.taxCents,
        totalCents: dto.totalCents,
        paymentId: dto.paymentId,
        createdAt: dto.createdAt,
      ),
    );
    expect(order.status, OrderStatus.unknown);
  });
}
