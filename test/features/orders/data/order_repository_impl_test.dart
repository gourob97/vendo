import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/exceptions.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/orders/data/models/order_dto.dart';
import 'package:vendo/features/orders/data/repositories/order_repository_impl.dart';
import 'package:vendo/features/orders/domain/entities/order.dart';

import '../../../helpers/mocks.dart';

void main() {
  late MockFirestoreOrderDataSource dataSource;
  late OrderRepositoryImpl repo;

  const address = OrderAddress(
    recipientName: 'Ada',
    line1: 'House 12',
    city: 'Dhaka',
  );

  final order = Order(
    id: 'oid',
    orderNumber: 'ORD-20260901-OID1',
    userId: 'u1',
    address: address,
    subtotalCents: 1000,
    shippingCents: 500,
    taxCents: 50,
    totalCents: 1550,
    paymentId: 'pay_1',
  );

  final dto = OrderDto(
    id: 'oid',
    orderNumber: 'ORD-20260901-OID1',
    userId: 'u1',
    status: 'placed',
    items: const [],
    address: const OrderAddressDto(
      recipientName: 'Ada',
      line1: 'House 12',
      city: 'Dhaka',
    ),
    subtotalCents: 1000,
    shippingCents: 500,
    taxCents: 50,
    totalCents: 1550,
    paymentId: 'pay_1',
  );

  setUp(() {
    dataSource = MockFirestoreOrderDataSource();
    repo = OrderRepositoryImpl(dataSource);
  });

  setUpAll(() {
    registerFallbackValue(dto);
  });

  test('create maps DTO to entity', () async {
    when(() => dataSource.create(any())).thenAnswer((_) async => dto);

    final result = await repo.create(order);
    result.when(
      success: (value) {
        expect(value.id, 'oid');
        expect(value.orderNumber, 'ORD-20260901-OID1');
      },
      failure: (_) => fail('expected success'),
    );
  });

  test('getById maps NotFoundException', () async {
    when(
      () => dataSource.getById('missing'),
    ).thenThrow(const NotFoundException('Order not found'));

    expect(
      await repo.getById('missing'),
      const Result<Order>.failure(Failure.notFound('Order not found')),
    );
  });

  test('findByPaymentId maps a hit', () async {
    when(() => dataSource.findByPaymentId('pay_1')).thenAnswer((_) async => dto);

    final result = await repo.findByPaymentId('pay_1');
    result.when(
      success: (value) => expect(value?.id, 'oid'),
      failure: (_) => fail('expected success'),
    );
  });

  test('findByPaymentId maps a miss to null', () async {
    when(() => dataSource.findByPaymentId('pay_x')).thenAnswer((_) async => null);

    expect(
      await repo.findByPaymentId('pay_x'),
      const Result<Order?>.success(null),
    );
  });
}
