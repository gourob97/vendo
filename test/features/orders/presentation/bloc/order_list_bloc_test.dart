import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/orders/domain/entities/order.dart';
import 'package:vendo/features/orders/domain/entities/order_page.dart';
import 'package:vendo/features/orders/presentation/bloc/order_list_bloc.dart';

import '../../../../helpers/mocks.dart';

void main() {
  late MockOrderRepository repo;
  late Completer<Result<OrderPage>> loadMoreCompleter;

  const address = OrderAddress(
    recipientName: 'Ada',
    line1: 'House 12',
    city: 'Dhaka',
  );

  final first = Order(
    id: 'o1',
    orderNumber: 'ORD-20260901-O1',
    userId: 'u1',
    address: address,
    subtotalCents: 1000,
    shippingCents: 500,
    taxCents: 50,
    totalCents: 1550,
    paymentId: 'pay_1',
    createdAt: DateTime.utc(2026, 9, 1),
  );

  final second = Order(
    id: 'o2',
    orderNumber: 'ORD-20260902-O2',
    userId: 'u1',
    address: address,
    subtotalCents: 2000,
    shippingCents: 500,
    taxCents: 100,
    totalCents: 2600,
    paymentId: 'pay_2',
    createdAt: DateTime.utc(2026, 9, 2),
  );

  final third = Order(
    id: 'o3',
    orderNumber: 'ORD-20260903-O3',
    userId: 'u1',
    address: address,
    subtotalCents: 3000,
    shippingCents: 500,
    taxCents: 150,
    totalCents: 3650,
    paymentId: 'pay_3',
    createdAt: DateTime.utc(2026, 9, 3),
  );

  OrderListBloc buildBloc() => OrderListBloc(orderRepository: repo);

  setUp(() {
    repo = MockOrderRepository();
  });

  test('starts in loading', () {
    expect(buildBloc().state, const OrderListState.loading());
  });

  blocTest<OrderListBloc, OrderListState>(
    'started emits loaded with the first page',
    build: () {
      when(() => repo.listMine()).thenAnswer(
        (_) async => Result.success(
          OrderPage(items: [first], nextCursor: 'o1'),
        ),
      );
      return buildBloc();
    },
    act: (bloc) => bloc.add(const OrderListEvent.started()),
    expect: () => [
      const OrderListState.loading(),
      OrderListState.loaded(orders: [first], nextCursor: 'o1'),
    ],
  );

  blocTest<OrderListBloc, OrderListState>(
    'started emits loaded with an empty list',
    build: () {
      when(() => repo.listMine()).thenAnswer(
        (_) async => const Result.success(OrderPage(items: [])),
      );
      return buildBloc();
    },
    act: (bloc) => bloc.add(const OrderListEvent.started()),
    expect: () => [
      const OrderListState.loading(),
      const OrderListState.loaded(orders: []),
    ],
  );

  blocTest<OrderListBloc, OrderListState>(
    'started emits error when the repo fails',
    build: () {
      when(() => repo.listMine()).thenAnswer(
        (_) async => const Result.failure(Failure.server('down')),
      );
      return buildBloc();
    },
    act: (bloc) => bloc.add(const OrderListEvent.started()),
    expect: () => [
      const OrderListState.loading(),
      const OrderListState.error(Failure.server('down')),
    ],
  );

  blocTest<OrderListBloc, OrderListState>(
    'loadMore appends the next page',
    build: () {
      when(() => repo.listMine(startAfterId: 'o1')).thenAnswer(
        (_) async => Result.success(OrderPage(items: [second])),
      );
      return buildBloc();
    },
    seed: () => OrderListState.loaded(orders: [first], nextCursor: 'o1'),
    act: (bloc) => bloc.add(const OrderListEvent.loadMoreRequested()),
    expect: () => [
      OrderListState.loaded(
        orders: [first],
        nextCursor: 'o1',
        isLoadingMore: true,
      ),
      OrderListState.loaded(orders: [first, second]),
    ],
  );

  blocTest<OrderListBloc, OrderListState>(
    'loadMore is ignored when there is no next cursor',
    build: buildBloc,
    seed: () => OrderListState.loaded(orders: [first]),
    act: (bloc) => bloc.add(const OrderListEvent.loadMoreRequested()),
    expect: () => <OrderListState>[],
    verify: (_) {
      verifyNever(() => repo.listMine(startAfterId: any(named: 'startAfterId')));
    },
  );

  blocTest<OrderListBloc, OrderListState>(
    'loadMore keeps the list and sets loadMoreFailure on error',
    build: () {
      when(() => repo.listMine(startAfterId: 'o1')).thenAnswer(
        (_) async => const Result.failure(Failure.network('offline')),
      );
      return buildBloc();
    },
    seed: () => OrderListState.loaded(orders: [first], nextCursor: 'o1'),
    act: (bloc) => bloc.add(const OrderListEvent.loadMoreRequested()),
    expect: () => [
      OrderListState.loaded(
        orders: [first],
        nextCursor: 'o1',
        isLoadingMore: true,
      ),
      OrderListState.loaded(
        orders: [first],
        nextCursor: 'o1',
        loadMoreFailure: const Failure.network('offline'),
      ),
    ],
  );

  blocTest<OrderListBloc, OrderListState>(
    'refresh replaces the first page without a full-screen loading state',
    build: () {
      when(() => repo.listMine()).thenAnswer(
        (_) async => Result.success(
          OrderPage(items: [second], nextCursor: 'o2'),
        ),
      );
      return buildBloc();
    },
    seed: () => OrderListState.loaded(orders: [first], nextCursor: 'o1'),
    act: (bloc) => bloc.add(const OrderListEvent.refreshRequested()),
    expect: () => [
      OrderListState.loaded(
        orders: [first],
        nextCursor: 'o1',
        isRefreshing: true,
      ),
      OrderListState.loaded(orders: [second], nextCursor: 'o2'),
    ],
  );

  blocTest<OrderListBloc, OrderListState>(
    'refresh keeps the list and sets refreshFailure on error',
    build: () {
      when(() => repo.listMine()).thenAnswer(
        (_) async => const Result.failure(Failure.network('offline')),
      );
      return buildBloc();
    },
    seed: () => OrderListState.loaded(orders: [first], nextCursor: 'o1'),
    act: (bloc) => bloc.add(const OrderListEvent.refreshRequested()),
    expect: () => [
      OrderListState.loaded(
        orders: [first],
        nextCursor: 'o1',
        isRefreshing: true,
      ),
      OrderListState.loaded(
        orders: [first],
        nextCursor: 'o1',
        refreshFailure: const Failure.network('offline'),
      ),
    ],
  );

  blocTest<OrderListBloc, OrderListState>(
    'refresh is ignored when not loaded',
    build: buildBloc,
    act: (bloc) => bloc.add(const OrderListEvent.refreshRequested()),
    expect: () => <OrderListState>[],
    verify: (_) {
      verifyNever(() => repo.listMine());
    },
  );

  blocTest<OrderListBloc, OrderListState>(
    'refresh discards in-flight loadMore result',
    build: () {
      loadMoreCompleter = Completer<Result<OrderPage>>();
      when(() => repo.listMine(startAfterId: 'o1')).thenAnswer(
        (_) => loadMoreCompleter.future,
      );
      when(() => repo.listMine()).thenAnswer(
        (_) async => Result.success(
          OrderPage(items: [second], nextCursor: 'o2'),
        ),
      );
      return buildBloc();
    },
    seed: () => OrderListState.loaded(orders: [first], nextCursor: 'o1'),
    act: (bloc) async {
      bloc.add(const OrderListEvent.loadMoreRequested());
      await Future<void>.delayed(Duration.zero);
      bloc.add(const OrderListEvent.refreshRequested());
      await Future<void>.delayed(Duration.zero);
      loadMoreCompleter.complete(
        Result.success(OrderPage(items: [third])),
      );
      await Future<void>.delayed(Duration.zero);
    },
    expect: () => [
      OrderListState.loaded(
        orders: [first],
        nextCursor: 'o1',
        isLoadingMore: true,
      ),
      OrderListState.loaded(
        orders: [first],
        nextCursor: 'o1',
        isLoadingMore: true,
        isRefreshing: true,
      ),
      OrderListState.loaded(orders: [second], nextCursor: 'o2'),
    ],
  );
}
