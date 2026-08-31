import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/cart/domain/entities/cart.dart';
import 'package:vendo/features/cart/presentation/bloc/cart_bloc.dart';

import '../../../../helpers/mocks.dart';

void main() {
  const headphones = CartItem(
    id: 'headphones__hp-black',
    productId: 'headphones',
    variantId: 'hp-black',
    name: 'Premium Headphones',
    unitPriceCents: 12900,
    quantity: 2,
  );
  const cart = Cart(items: [headphones]);

  late MockCartRepository repo;
  late StreamController<Result<Cart>> cartStream;

  setUpAll(() {
    registerFallbackValue(headphones);
  });

  setUp(() {
    repo = MockCartRepository();
    cartStream = StreamController<Result<Cart>>.broadcast();
    when(() => repo.watchCart()).thenAnswer((_) => cartStream.stream);
  });

  tearDown(() async {
    await cartStream.close();
  });

  CartBloc buildBloc() => CartBloc(cartRepository: repo);

  test('starts in loading', () {
    expect(buildBloc().state, const CartState.loading());
  });

  blocTest<CartBloc, CartState>(
    'emits loaded when watch succeeds',
    build: () {
      when(() => repo.watchCart()).thenAnswer(
        (_) => Stream.value(const Result.success(cart)),
      );
      return buildBloc();
    },
    act: (bloc) => bloc.add(const CartEvent.started()),
    wait: const Duration(milliseconds: 20),
    expect: () => [
      const CartState.loading(),
      const CartState.loaded(cart: cart),
    ],
  );

  blocTest<CartBloc, CartState>(
    'empty snapshot is loaded with no items',
    build: () {
      when(() => repo.watchCart()).thenAnswer(
        (_) => Stream.value(const Result.success(Cart())),
      );
      return buildBloc();
    },
    act: (bloc) => bloc.add(const CartEvent.started()),
    wait: const Duration(milliseconds: 20),
    expect: () => [
      const CartState.loading(),
      const CartState.loaded(cart: Cart()),
    ],
  );

  blocTest<CartBloc, CartState>(
    'watch failure emits error',
    build: () {
      when(() => repo.watchCart()).thenAnswer(
        (_) => Stream.value(const Result.failure(Failure.permission('denied'))),
      );
      return buildBloc();
    },
    act: (bloc) => bloc.add(const CartEvent.started()),
    wait: const Duration(milliseconds: 20),
    expect: () => [
      const CartState.loading(),
      const CartState.error(Failure.permission('denied')),
    ],
  );

  test('stock failure on qty change keeps items and sets actionFailure', () async {
    when(() => repo.watchCart()).thenAnswer((_) async* {
      yield const Result.success(cart);
      yield* cartStream.stream;
    });
    when(() => repo.setQuantity(headphones.id, 3)).thenAnswer(
      (_) async => const Result.failure(Failure.stock('Only 2 available')),
    );

    final bloc = buildBloc();
    final states = <CartState>[];
    final sub = bloc.stream.listen(states.add);

    bloc.add(const CartEvent.started());
    await Future<void>.delayed(const Duration(milliseconds: 20));
    bloc.add(
      CartEvent.quantityChanged(lineId: headphones.id, quantity: 3),
    );
    await Future<void>.delayed(const Duration(milliseconds: 30));

    expect(
      states.last,
      const CartState.loaded(
        cart: cart,
        actionFailure: Failure.stock('Only 2 available'),
      ),
    );
    expect(states.last.itemCount, 2);

    await sub.cancel();
    await bloc.close();
  });

  test('successful add bumps addSuccessSignal', () async {
    when(() => repo.watchCart()).thenAnswer((_) async* {
      yield const Result.success(Cart());
      yield* cartStream.stream;
    });
    when(
      () => repo.addItem(any()),
    ).thenAnswer((_) async => const Result.success(Unit()));

    final bloc = buildBloc();
    final states = <CartState>[];
    final sub = bloc.stream.listen(states.add);

    bloc.add(const CartEvent.started());
    await Future<void>.delayed(const Duration(milliseconds: 20));
    bloc.add(const CartEvent.itemAdded(headphones));
    await Future<void>.delayed(const Duration(milliseconds: 30));

    expect(
      states.last,
      const CartState.loaded(cart: Cart(), addSuccessSignal: 1),
    );

    await sub.cancel();
    await bloc.close();
  });

  test('successful remove drops the line from loaded cart', () async {
    when(() => repo.watchCart()).thenAnswer((_) async* {
      yield const Result.success(cart);
      yield* cartStream.stream;
    });
    when(
      () => repo.removeItem(headphones.id),
    ).thenAnswer((_) async => const Result.success(Unit()));

    final bloc = buildBloc();
    final states = <CartState>[];
    final sub = bloc.stream.listen(states.add);

    bloc.add(const CartEvent.started());
    await Future<void>.delayed(const Duration(milliseconds: 20));
    bloc.add(CartEvent.itemRemoved(headphones.id));
    await Future<void>.delayed(const Duration(milliseconds: 30));

    expect(
      states.last,
      const CartState.loaded(cart: Cart(), removeSuccessSignal: 1),
    );

    await sub.cancel();
    await bloc.close();
  });
}
