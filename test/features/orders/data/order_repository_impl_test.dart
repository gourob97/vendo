import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/exceptions.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/orders/data/models/order_dto.dart';
import 'package:vendo/features/orders/data/repositories/order_repository_impl.dart';
import 'package:vendo/features/orders/domain/entities/order.dart';
import 'package:vendo/features/orders/domain/entities/order_page.dart';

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

  test('getById maps PermissionException to notFound', () async {
    when(
      () => dataSource.getById('foreign'),
    ).thenThrow(const PermissionException('Permission denied'));

    expect(
      await repo.getById('foreign'),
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

  test('listMine maps a page of DTOs', () async {
    when(() => dataSource.listMine()).thenAnswer(
      (_) async => OrderDtoPage(items: [dto], nextCursor: 'oid'),
    );

    final result = await repo.listMine();
    result.when(
      success: (page) {
        expect(page.items, hasLength(1));
        expect(page.items.first.id, 'oid');
        expect(page.nextCursor, 'oid');
      },
      failure: (_) => fail('expected success'),
    );
  });

  test('listMine maps empty page', () async {
    when(() => dataSource.listMine(startAfterId: 'oid')).thenAnswer(
      (_) async => const OrderDtoPage(items: []),
    );

    expect(
      await repo.listMine(startAfterId: 'oid'),
      const Result.success(OrderPage(items: [])),
    );
  });

  test('listMine maps NotFoundException', () async {
    when(() => dataSource.listMine(startAfterId: 'missing')).thenThrow(
      const NotFoundException('Order cursor not found'),
    );

    expect(
      await repo.listMine(startAfterId: 'missing'),
      const Result.failure(Failure.notFound('Order cursor not found')),
    );
  });

  test('watchOrder maps DTOs to entities', () async {
    when(() => dataSource.watchById('oid')).thenAnswer(
      (_) => Stream.value(dto),
    );

    final result = await repo.watchOrder('oid').first;
    result.when(
      success: (value) {
        expect(value.id, 'oid');
        expect(value.status, OrderStatus.placed);
      },
      failure: (_) => fail('expected success'),
    );
  });

  test('watchOrder maps NotFoundException to Failure.notFound', () async {
    when(() => dataSource.watchById('missing')).thenAnswer(
      (_) => Stream.error(const NotFoundException('Order not found')),
    );

    expect(
      await repo.watchOrder('missing').first,
      const Result<Order>.failure(Failure.notFound('Order not found')),
    );
  });

  test('watchOrder maps PermissionException to Failure.notFound', () async {
    when(() => dataSource.watchById('foreign')).thenAnswer(
      (_) => Stream.error(const PermissionException('Permission denied')),
    );

    expect(
      await repo.watchOrder('foreign').first,
      const Result<Order>.failure(Failure.notFound('Order not found')),
    );
  });
}
