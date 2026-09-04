import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/orders/domain/entities/order.dart';
import 'package:vendo/features/orders/presentation/bloc/order_detail_bloc.dart';

import '../../../../helpers/mocks.dart';

void main() {
  late MockOrderRepository repo;

  const address = OrderAddress(
    recipientName: 'Ada',
    line1: 'House 12',
    city: 'Dhaka',
    phone: '01700000000',
  );

  final order = Order(
    id: 'o1',
    orderNumber: 'ORD-20260901-O1',
    userId: 'u1',
    status: OrderStatus.confirmed,
    items: const [
      OrderLine(
        productId: 'p1',
        variantId: 'v1',
        name: 'Tee',
        unitPriceCents: 1000,
        quantity: 2,
      ),
    ],
    address: address,
    subtotalCents: 2000,
    shippingCents: 500,
    taxCents: 100,
    totalCents: 2600,
    paymentId: 'pay_1',
    createdAt: DateTime.utc(2026, 9, 1),
  );

  OrderDetailBloc buildBloc({String orderId = 'o1'}) => OrderDetailBloc(
    orderRepository: repo,
    orderId: orderId,
  );

  setUp(() {
    repo = MockOrderRepository();
  });

  test('starts in loading', () {
    expect(buildBloc().state, const OrderDetailState.loading());
  });

  blocTest<OrderDetailBloc, OrderDetailState>(
    'started with empty id emits notFound without calling repo',
    build: () => buildBloc(orderId: ''),
    act: (bloc) => bloc.add(const OrderDetailEvent.started()),
    expect: () => [
      const OrderDetailState.error(Failure.notFound('Order not found')),
    ],
    verify: (_) {
      verifyNever(() => repo.watchOrder(any()));
    },
  );

  blocTest<OrderDetailBloc, OrderDetailState>(
    'started emits loaded on success',
    build: () {
      when(() => repo.watchOrder('o1')).thenAnswer(
        (_) async* {
          yield Result.success(order);
        },
      );
      return buildBloc();
    },
    act: (bloc) => bloc.add(const OrderDetailEvent.started()),
    expect: () => [
      const OrderDetailState.loading(),
      OrderDetailState.loaded(order),
    ],
  );

  blocTest<OrderDetailBloc, OrderDetailState>(
    'started re-emits when the stream status changes',
    build: () {
      when(() => repo.watchOrder('o1')).thenAnswer(
        (_) async* {
          yield Result.success(order);
          yield Result.success(order.copyWith(status: OrderStatus.shipped));
        },
      );
      return buildBloc();
    },
    act: (bloc) => bloc.add(const OrderDetailEvent.started()),
    expect: () => [
      const OrderDetailState.loading(),
      OrderDetailState.loaded(order),
      OrderDetailState.loaded(order.copyWith(status: OrderStatus.shipped)),
    ],
  );

  blocTest<OrderDetailBloc, OrderDetailState>(
    'started emits error when the repo fails',
    build: () {
      when(() => repo.watchOrder('o1')).thenAnswer(
        (_) async* {
          yield const Result.failure(Failure.server('down'));
        },
      );
      return buildBloc();
    },
    act: (bloc) => bloc.add(const OrderDetailEvent.started()),
    expect: () => [
      const OrderDetailState.loading(),
      const OrderDetailState.error(Failure.server('down')),
    ],
  );

  blocTest<OrderDetailBloc, OrderDetailState>(
    'retried re-subscribes to the order stream',
    build: () {
      when(() => repo.watchOrder('o1')).thenAnswer(
        (_) async* {
          yield Result.success(order);
        },
      );
      return buildBloc();
    },
    seed: () => const OrderDetailState.error(Failure.network('offline')),
    act: (bloc) => bloc.add(const OrderDetailEvent.retried()),
    expect: () => [
      const OrderDetailState.loading(),
      OrderDetailState.loaded(order),
    ],
  );

  blocTest<OrderDetailBloc, OrderDetailState>(
    'keeps last order and sets streamFailure when watch fails after load',
    build: () {
      when(() => repo.watchOrder('o1')).thenAnswer(
        (_) async* {
          yield Result.success(order);
          yield const Result.failure(Failure.network('offline'));
        },
      );
      return buildBloc();
    },
    act: (bloc) => bloc.add(const OrderDetailEvent.started()),
    expect: () => [
      const OrderDetailState.loading(),
      OrderDetailState.loaded(order),
      OrderDetailState.loaded(
        order,
        streamFailure: const Failure.network('offline'),
      ),
    ],
  );
}
