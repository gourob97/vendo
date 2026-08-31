import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/products/domain/entities/product_detail.dart';
import 'package:vendo/features/products/presentation/cubit/product_detail_cubit.dart';

import '../../../../helpers/mocks.dart';

void main() {
  late MockProductRepository repo;

  const black = ProductVariant(id: 'hp-black', color: 'Black', stockQty: 18);
  const white = ProductVariant(id: 'hp-white', color: 'White', stockQty: 4);
  const navy = ProductVariant(id: 'hp-navy', color: 'Navy', stockQty: 0);

  const headphones = ProductDetail(
    id: 'headphones',
    name: 'Premium Headphones',
    description: 'Wireless ANC',
    priceCents: 12900,
    imageUrls: ['https://img/a.jpg'],
    variants: [black, white, navy],
  );

  ProductDetailCubit buildCubit() =>
      ProductDetailCubit(productRepository: repo, productId: 'headphones');

  setUp(() {
    repo = MockProductRepository();
  });

  test('starts in loading', () {
    expect(buildCubit().state, const ProductDetailState.loading());
  });

  blocTest<ProductDetailCubit, ProductDetailState>(
    'load emits loaded with first in-stock variant',
    build: () {
      when(
        () => repo.getById('headphones'),
      ).thenAnswer((_) async => const Result.success(headphones));
      return buildCubit();
    },
    act: (c) => c.load(),
    expect: () => [
      ProductDetailState.loaded(
        product: headphones,
        selectedVariant: black,
        selectedColor: 'Black',
        quantity: 1,
      ),
    ],
  );

  blocTest<ProductDetailCubit, ProductDetailState>(
    'load emits error when repo fails',
    build: () {
      when(
        () => repo.getById('headphones'),
      ).thenAnswer((_) async => const Result.failure(Failure.notFound()));
      return buildCubit();
    },
    act: (c) => c.load(),
    expect: () => [const ProductDetailState.error(Failure.notFound())],
  );

  blocTest<ProductDetailCubit, ProductDetailState>(
    'selectColor switches variant and clamps quantity',
    build: buildCubit,
    seed: () => const ProductDetailState.loaded(
      product: headphones,
      selectedVariant: black,
      selectedColor: 'Black',
      quantity: 10,
    ),
    act: (c) => c.selectColor('White'),
    expect: () => [
      ProductDetailState.loaded(
        product: headphones,
        selectedVariant: white,
        selectedColor: 'White',
        quantity: 4,
      ),
    ],
  );

  blocTest<ProductDetailCubit, ProductDetailState>(
    'addToCart increments signal when in stock',
    build: buildCubit,
    seed: () => const ProductDetailState.loaded(
      product: headphones,
      selectedVariant: black,
      selectedColor: 'Black',
      quantity: 1,
    ),
    act: (c) => c.addToCart(),
    expect: () => [
      ProductDetailState.loaded(
        product: headphones,
        selectedVariant: black,
        selectedColor: 'Black',
        quantity: 1,
        addToCartSignal: 1,
      ),
    ],
  );

  blocTest<ProductDetailCubit, ProductDetailState>(
    'addToCart is a no-op when out of stock',
    build: buildCubit,
    seed: () => const ProductDetailState.loaded(
      product: headphones,
      selectedVariant: navy,
      selectedColor: 'Navy',
      quantity: 1,
    ),
    act: (c) => c.addToCart(),
    expect: () => <ProductDetailState>[],
  );

  blocTest<ProductDetailCubit, ProductDetailState>(
    'incrementQuantity stops at stock',
    build: buildCubit,
    seed: () => const ProductDetailState.loaded(
      product: headphones,
      selectedVariant: white,
      selectedColor: 'White',
      quantity: 4,
    ),
    act: (c) => c.incrementQuantity(),
    expect: () => <ProductDetailState>[],
  );
}
