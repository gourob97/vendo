import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/products/data/datasources/firestore_product_datasource.dart';
import 'package:vendo/features/products/domain/entities/product.dart';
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
}
