import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/products/data/datasources/firestore_product_datasource.dart';
import 'package:vendo/features/products/domain/entities/product.dart';
import 'package:vendo/features/products/domain/entities/product_filter.dart';
import 'package:vendo/features/products/presentation/bloc/search_bloc.dart';

import '../../../../helpers/mocks.dart';

void main() {
  late MockProductRepository repo;

  const earbuds = Product(
    id: 'wireless-earbuds',
    name: 'Wireless Earbuds',
    priceCents: 7900,
    imageUrl: 'https://img/e.jpg',
  );

  SearchBloc buildBloc() => SearchBloc(productRepository: repo);

  setUpAll(() {
    registerFallbackValue(ProductFilter.empty);
  });

  setUp(() {
    repo = MockProductRepository();
  });

  test('starts idle', () {
    expect(buildBloc().state, const SearchState.idle());
  });

  test('tokenizeProductSearch splits and lowercases', () {
    expect(tokenizeProductSearch('  Wireless Earbuds! '), [
      'wireless',
      'earbuds',
    ]);
    expect(tokenizeProductSearch('   '), isEmpty);
  });

  blocTest<SearchBloc, SearchState>(
    'queryChanged emits loaded after debounce',
    build: () {
      when(
        () => repo.search('earbuds'),
      ).thenAnswer((_) async => const Result.success([earbuds]));
      return buildBloc();
    },
    act: (bloc) => bloc.add(const SearchEvent.queryChanged('earbuds')),
    wait: const Duration(milliseconds: 350),
    expect: () => [
      const SearchState.loading(),
      const SearchState.loaded(products: [earbuds], query: 'earbuds'),
    ],
  );

  blocTest<SearchBloc, SearchState>(
    'blank query after debounce emits idle',
    build: buildBloc,
    act: (bloc) => bloc.add(const SearchEvent.queryChanged('   ')),
    wait: const Duration(milliseconds: 350),
    expect: () => [const SearchState.idle()],
  );

  blocTest<SearchBloc, SearchState>(
    'cleared emits idle immediately',
    build: buildBloc,
    seed: () => const SearchState.loaded(products: [earbuds], query: 'earbuds'),
    act: (bloc) => bloc.add(const SearchEvent.cleared()),
    expect: () => [const SearchState.idle()],
  );

  blocTest<SearchBloc, SearchState>(
    'queryChanged emits error when repo fails',
    build: () {
      when(
        () => repo.search('earbuds'),
      ).thenAnswer((_) async => const Result.failure(Failure.server('down')));
      return buildBloc();
    },
    act: (bloc) => bloc.add(const SearchEvent.queryChanged('earbuds')),
    wait: const Duration(milliseconds: 350),
    expect: () => [
      const SearchState.loading(),
      const SearchState.error(
        failure: Failure.server('down'),
        query: 'earbuds',
      ),
    ],
  );

  blocTest<SearchBloc, SearchState>(
    'filtersChanged while idle stores the filter without searching',
    build: buildBloc,
    act: (bloc) => bloc.add(
      const SearchEvent.filtersChanged(
        ProductFilter(categoryId: 'electronics'),
      ),
    ),
    expect: () => [
      const SearchState.idle(filter: ProductFilter(categoryId: 'electronics')),
    ],
    verify: (_) {
      verifyNever(() => repo.search(any(), filter: any(named: 'filter')));
    },
  );

  blocTest<SearchBloc, SearchState>(
    'filtersChanged after a query re-runs search with the filter',
    build: () {
      when(
        () => repo.search(any(), filter: any(named: 'filter')),
      ).thenAnswer((_) async => const Result.success([earbuds]));
      return buildBloc();
    },
    act: (bloc) async {
      bloc.add(const SearchEvent.queryChanged('earbuds'));
      await Future<void>.delayed(const Duration(milliseconds: 350));
      bloc.add(
        const SearchEvent.filtersChanged(
          ProductFilter(minPriceCents: 2000, maxPriceCents: 10000),
        ),
      );
    },
    expect: () => [
      const SearchState.loading(),
      const SearchState.loaded(products: [earbuds], query: 'earbuds'),
      const SearchState.loading(
        filter: ProductFilter(minPriceCents: 2000, maxPriceCents: 10000),
      ),
      const SearchState.loaded(
        products: [earbuds],
        query: 'earbuds',
        filter: ProductFilter(minPriceCents: 2000, maxPriceCents: 10000),
      ),
    ],
    verify: (_) {
      verify(
        () => repo.search('earbuds', filter: ProductFilter.empty),
      ).called(1);
      verify(
        () => repo.search(
          'earbuds',
          filter: const ProductFilter(
            minPriceCents: 2000,
            maxPriceCents: 10000,
          ),
        ),
      ).called(1);
    },
  );

  blocTest<SearchBloc, SearchState>(
    'filtersCleared re-runs the current query without a filter',
    build: () {
      when(
        () => repo.search(any(), filter: any(named: 'filter')),
      ).thenAnswer((_) async => const Result.success([earbuds]));
      return buildBloc();
    },
    act: (bloc) async {
      bloc.add(const SearchEvent.queryChanged('earbuds'));
      await Future<void>.delayed(const Duration(milliseconds: 350));
      bloc.add(
        const SearchEvent.filtersChanged(ProductFilter(categoryId: 'fashion')),
      );
      await Future<void>.delayed(Duration.zero);
      bloc.add(const SearchEvent.filtersCleared());
    },
    expect: () => [
      const SearchState.loading(),
      const SearchState.loaded(products: [earbuds], query: 'earbuds'),
      const SearchState.loading(filter: ProductFilter(categoryId: 'fashion')),
      const SearchState.loaded(
        products: [earbuds],
        query: 'earbuds',
        filter: ProductFilter(categoryId: 'fashion'),
      ),
      const SearchState.loading(),
      const SearchState.loaded(products: [earbuds], query: 'earbuds'),
    ],
  );

  blocTest<SearchBloc, SearchState>(
    'clearing price keeps the category filter',
    build: () {
      when(
        () => repo.search(any(), filter: any(named: 'filter')),
      ).thenAnswer((_) async => const Result.success([earbuds]));
      return buildBloc();
    },
    act: (bloc) async {
      bloc.add(const SearchEvent.queryChanged('earbuds'));
      await Future<void>.delayed(const Duration(milliseconds: 350));
      bloc.add(
        const SearchEvent.filtersChanged(
          ProductFilter(
            categoryId: 'fashion',
            minPriceCents: 2000,
            maxPriceCents: 10000,
          ),
        ),
      );
      await Future<void>.delayed(Duration.zero);
      bloc.add(
        const SearchEvent.filtersChanged(ProductFilter(categoryId: 'fashion')),
      );
    },
    expect: () => [
      const SearchState.loading(),
      const SearchState.loaded(products: [earbuds], query: 'earbuds'),
      const SearchState.loading(
        filter: ProductFilter(
          categoryId: 'fashion',
          minPriceCents: 2000,
          maxPriceCents: 10000,
        ),
      ),
      const SearchState.loaded(
        products: [earbuds],
        query: 'earbuds',
        filter: ProductFilter(
          categoryId: 'fashion',
          minPriceCents: 2000,
          maxPriceCents: 10000,
        ),
      ),
      const SearchState.loading(filter: ProductFilter(categoryId: 'fashion')),
      const SearchState.loaded(
        products: [earbuds],
        query: 'earbuds',
        filter: ProductFilter(categoryId: 'fashion'),
      ),
    ],
  );
}
