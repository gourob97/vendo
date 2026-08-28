import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/home/presentation/cubit/home_cubit.dart';
import 'package:vendo/features/products/domain/entities/category.dart';
import 'package:vendo/features/products/domain/entities/product.dart';

import '../../../../helpers/mocks.dart';

void main() {
  late MockProductRepository repo;
  late HomeCubit cubit;

  const headphones = Product(
    id: 'headphones',
    name: 'Premium Headphones',
    priceCents: 12900,
    imageUrl: 'https://img/a.jpg',
  );

  const electronics = Category(
    id: 'electronics',
    name: 'Electronics',
    imageUrl: 'https://img/cat.jpg',
    productCount: 2,
  );

  setUp(() {
    repo = MockProductRepository();
    cubit = HomeCubit(productRepository: repo);
    when(
      () => repo.getCategories(),
    ).thenAnswer((_) async => const Result.success([electronics]));
  });

  tearDown(() => cubit.close());

  test('starts in loading', () {
    expect(cubit.state, const HomeState.loading());
  });

  test('load emits loaded with featured products and categories', () async {
    when(
      () => repo.getFeatured(),
    ).thenAnswer((_) async => const Result.success([headphones]));

    await cubit.load();

    expect(cubit.state, const HomeState.loaded([headphones], [electronics]));
    verify(() => repo.getFeatured()).called(1);
    verify(() => repo.getCategories()).called(1);
  });

  test('load emits error when featured fails', () async {
    when(
      () => repo.getFeatured(),
    ).thenAnswer((_) async => const Result.failure(Failure.server('down')));

    await cubit.load();

    expect(cubit.state, const HomeState.error(Failure.server('down')));
  });

  test('load emits error when categories fail', () async {
    when(
      () => repo.getFeatured(),
    ).thenAnswer((_) async => const Result.success([headphones]));
    when(() => repo.getCategories()).thenAnswer(
      (_) async => const Result.failure(Failure.permission('denied')),
    );

    await cubit.load();

    expect(cubit.state, const HomeState.error(Failure.permission('denied')));
  });
}
