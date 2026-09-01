import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/exceptions.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/cart/data/models/cart_dto.dart';
import 'package:vendo/features/cart/data/repositories/cart_repository_impl.dart';
import 'package:vendo/features/cart/domain/entities/cart.dart';

import '../../../helpers/mocks.dart';

void main() {
  late MockFirestoreCartDataSource dataSource;
  late CartRepositoryImpl repo;

  const headphones = CartItem(
    id: 'headphones__hp-black',
    productId: 'headphones',
    variantId: 'hp-black',
    name: 'Premium Headphones',
    imageUrl: 'https://img/a.jpg',
    color: 'Black',
    unitPriceCents: 12900,
    quantity: 1,
  );

  setUp(() {
    dataSource = MockFirestoreCartDataSource();
    repo = CartRepositoryImpl(dataSource);
  });

  setUpAll(() {
    registerFallbackValue(
      const CartItemDto(
        id: 'id',
        productId: 'p',
        variantId: 'v',
        name: 'n',
        unitPriceCents: 0,
        quantity: 1,
      ),
    );
  });

  test('watchCart maps empty DTO to empty Cart', () async {
    when(
      () => dataSource.watchCart(),
    ).thenAnswer((_) => Stream.value(const CartDto()));

    expect(await repo.watchCart().first, const Result<Cart>.success(Cart()));
  });

  test('watchCart maps DTOs to entities', () async {
    when(() => dataSource.watchCart()).thenAnswer(
      (_) => Stream.value(
        CartDto(
          items: {
            headphones.id: const CartItemDto(
              id: 'headphones__hp-black',
              productId: 'headphones',
              variantId: 'hp-black',
              name: 'Premium Headphones',
              imageUrl: 'https://img/a.jpg',
              color: 'Black',
              unitPriceCents: 12900,
              quantity: 1,
            ),
          },
        ),
      ),
    );

    final result = await repo.watchCart().first;
    result.when(
      success: (cart) => expect(cart.items, [headphones]),
      failure: (_) => fail('expected success'),
    );
  });

  test('watchCart maps PermissionException to Failure.permission', () async {
    when(() => dataSource.watchCart()).thenAnswer(
      (_) => Stream.error(const PermissionException('denied')),
    );

    expect(
      await repo.watchCart().first,
      const Result<Cart>.failure(Failure.permission('denied')),
    );
  });

  test('addItem maps StockException to Failure.stock', () async {
    when(
      () => dataSource.addItem(any()),
    ).thenThrow(const StockException('Only 2 available'));

    final result = await repo.addItem(headphones);

    expect(
      result,
      const Result<Unit>.failure(Failure.stock('Only 2 available')),
    );
  });

  test('setQuantity maps ServerException to Failure.server', () async {
    when(
      () => dataSource.setQuantity('line', 2),
    ).thenThrow(const ServerException('down'));

    expect(
      await repo.setQuantity('line', 2),
      const Result<Unit>.failure(Failure.server('down')),
    );
  });

  test('removeItem succeeds', () async {
    when(() => dataSource.removeItem('line')).thenAnswer((_) async {});

    expect(await repo.removeItem('line'), const Result<Unit>.success(Unit()));
  });

  test('getCart maps DTO to entity', () async {
    when(() => dataSource.getCart()).thenAnswer((_) async => const CartDto());

    expect(await repo.getCart(), const Result<Cart>.success(Cart()));
  });

  test('clearCart succeeds', () async {
    when(() => dataSource.clearCart()).thenAnswer((_) async {});

    expect(await repo.clearCart(), const Result<Unit>.success(Unit()));
  });
}
