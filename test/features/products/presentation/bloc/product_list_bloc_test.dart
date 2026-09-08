import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/products/domain/entities/product.dart';
import 'package:vendo/features/products/domain/entities/product_page.dart';
import 'package:vendo/features/products/domain/entities/product_sort.dart';
import 'package:vendo/features/products/presentation/bloc/product_list_bloc.dart';

import '../../../../helpers/mocks.dart';

void main() {
  late MockProductRepository repo;
  late Completer<Result<ProductPage>> newestCompleter;

  const headphones = Product(
    id: 'headphones',
    name: 'Premium Headphones',
    priceCents: 12900,
    imageUrl: 'https://img/a.jpg',
  );
  const speaker = Product(
    id: 'speaker',
    name: 'Smart Speaker',
    priceCents: 4500,
    imageUrl: 'https://img/b.jpg',
  );

  ProductListBloc buildBloc() =>
      ProductListBloc(productRepository: repo, categoryId: 'electronics');

  setUpAll(() {
    registerFallbackValue(ProductSort.newest);
  });

  setUp(() {
    repo = MockProductRepository();
    newestCompleter = Completer<Result<ProductPage>>();
  });

  test('starts in loading', () {
    expect(buildBloc().state, const ProductListState.loading());
  });

  blocTest<ProductListBloc, ProductListState>(
    'started emits loaded with the first page',
    build: () {
      when(
        () => repo.getByCategory('electronics', sort: ProductSort.newest),
      ).thenAnswer(
        (_) async => const Result.success(
          ProductPage(items: [headphones], nextCursor: 'headphones'),
        ),
      );
      return buildBloc();
    },
    act: (bloc) => bloc.add(const ProductListEvent.started()),
    expect: () => [
      const ProductListState.loading(),
      const ProductListState.loaded(
        products: [headphones],
        nextCursor: 'headphones',
      ),
    ],
  );

  blocTest<ProductListBloc, ProductListState>(
    'started emits loaded with an empty list',
    build: () {
      when(
        () => repo.getByCategory('electronics', sort: ProductSort.newest),
      ).thenAnswer((_) async => const Result.success(ProductPage(items: [])));
      return buildBloc();
    },
    act: (bloc) => bloc.add(const ProductListEvent.started()),
    expect: () => [
      const ProductListState.loading(),
      const ProductListState.loaded(products: []),
    ],
  );

  blocTest<ProductListBloc, ProductListState>(
    'started emits error when the repo fails',
    build: () {
      when(
        () => repo.getByCategory('electronics', sort: ProductSort.newest),
      ).thenAnswer((_) async => const Result.failure(Failure.server('down')));
      return buildBloc();
    },
    act: (bloc) => bloc.add(const ProductListEvent.started()),
    expect: () => [
      const ProductListState.loading(),
      const ProductListState.error(Failure.server('down')),
    ],
  );

  blocTest<ProductListBloc, ProductListState>(
    'loadMore appends the next page',
    build: () {
      when(
        () => repo.getByCategory(
          'electronics',
          startAfterId: 'headphones',
          sort: ProductSort.newest,
        ),
      ).thenAnswer(
        (_) async => const Result.success(ProductPage(items: [speaker])),
      );
      return buildBloc();
    },
    seed: () => const ProductListState.loaded(
      products: [headphones],
      nextCursor: 'headphones',
    ),
    act: (bloc) => bloc.add(const ProductListEvent.loadMoreRequested()),
    expect: () => [
      const ProductListState.loaded(
        products: [headphones],
        nextCursor: 'headphones',
        isLoadingMore: true,
      ),
      const ProductListState.loaded(products: [headphones, speaker]),
    ],
  );

  blocTest<ProductListBloc, ProductListState>(
    'loadMore is ignored when there is no next cursor',
    build: buildBloc,
    seed: () => const ProductListState.loaded(products: [headphones]),
    act: (bloc) => bloc.add(const ProductListEvent.loadMoreRequested()),
    expect: () => <ProductListState>[],
    verify: (_) {
      verifyNever(
        () => repo.getByCategory(
          any(),
          startAfterId: any(named: 'startAfterId'),
          sort: any(named: 'sort'),
        ),
      );
    },
  );

  blocTest<ProductListBloc, ProductListState>(
    'loadMore failure keeps existing products',
    build: () {
      when(
        () => repo.getByCategory(
          'electronics',
          startAfterId: 'headphones',
          sort: ProductSort.newest,
        ),
      ).thenAnswer(
        (_) async => const Result.failure(Failure.network('offline')),
      );
      return buildBloc();
    },
    seed: () => const ProductListState.loaded(
      products: [headphones],
      nextCursor: 'headphones',
    ),
    act: (bloc) => bloc.add(const ProductListEvent.loadMoreRequested()),
    expect: () => [
      const ProductListState.loaded(
        products: [headphones],
        nextCursor: 'headphones',
        isLoadingMore: true,
      ),
      const ProductListState.loaded(
        products: [headphones],
        nextCursor: 'headphones',
        loadMoreFailure: Failure.network('offline'),
      ),
    ],
  );

  blocTest<ProductListBloc, ProductListState>(
    'sortChanged reloads the first page with the new sort',
    build: () {
      when(
        () => repo.getByCategory('electronics', sort: ProductSort.priceLowHigh),
      ).thenAnswer(
        (_) async => const Result.success(ProductPage(items: [speaker])),
      );
      return buildBloc();
    },
    seed: () => const ProductListState.loaded(
      products: [headphones],
      nextCursor: 'headphones',
    ),
    act: (bloc) =>
        bloc.add(const ProductListEvent.sortChanged(ProductSort.priceLowHigh)),
    expect: () => [
      const ProductListState.loading(sort: ProductSort.priceLowHigh),
      const ProductListState.loaded(
        products: [speaker],
        sort: ProductSort.priceLowHigh,
      ),
    ],
  );

  blocTest<ProductListBloc, ProductListState>(
    'sortChanged is ignored when the sort is already selected',
    build: buildBloc,
    seed: () => const ProductListState.loaded(products: [headphones]),
    act: (bloc) =>
        bloc.add(const ProductListEvent.sortChanged(ProductSort.newest)),
    expect: () => <ProductListState>[],
    verify: (_) {
      verifyNever(() => repo.getByCategory(any(), sort: any(named: 'sort')));
    },
  );

  blocTest<ProductListBloc, ProductListState>(
    'stale started result does not overwrite a newer sort',
    build: () {
      when(
        () => repo.getByCategory('electronics', sort: ProductSort.newest),
      ).thenAnswer((_) => newestCompleter.future);
      when(
        () => repo.getByCategory('electronics', sort: ProductSort.priceLowHigh),
      ).thenAnswer(
        (_) async => const Result.success(ProductPage(items: [speaker])),
      );
      return buildBloc();
    },
    act: (bloc) async {
      bloc.add(const ProductListEvent.started());
      await Future<void>.delayed(Duration.zero);
      bloc.add(const ProductListEvent.sortChanged(ProductSort.priceLowHigh));
      await Future<void>.delayed(Duration.zero);
      newestCompleter.complete(
        const Result.success(ProductPage(items: [headphones])),
      );
    },
    expect: () => [
      const ProductListState.loading(),
      const ProductListState.loading(sort: ProductSort.priceLowHigh),
      const ProductListState.loaded(
        products: [speaker],
        sort: ProductSort.priceLowHigh,
      ),
    ],
  );

  blocTest<ProductListBloc, ProductListState>(
    'loadMore passes the current sort',
    build: () {
      when(
        () => repo.getByCategory(
          'electronics',
          startAfterId: 'headphones',
          sort: ProductSort.priceLowHigh,
        ),
      ).thenAnswer(
        (_) async => const Result.success(ProductPage(items: [speaker])),
      );
      return buildBloc();
    },
    seed: () => const ProductListState.loaded(
      products: [headphones],
      nextCursor: 'headphones',
      sort: ProductSort.priceLowHigh,
    ),
    act: (bloc) => bloc.add(const ProductListEvent.loadMoreRequested()),
    expect: () => [
      const ProductListState.loaded(
        products: [headphones],
        nextCursor: 'headphones',
        sort: ProductSort.priceLowHigh,
        isLoadingMore: true,
      ),
      const ProductListState.loaded(
        products: [headphones, speaker],
        sort: ProductSort.priceLowHigh,
      ),
    ],
  );
}
