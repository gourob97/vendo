import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/products/domain/entities/category.dart';
import 'package:vendo/features/products/presentation/cubit/categories_cubit.dart';

import '../../../../helpers/mocks.dart';

void main() {
  late MockProductRepository repo;
  late CategoriesCubit cubit;

  const electronics = Category(
    id: 'electronics',
    name: 'Electronics',
    imageUrl: 'https://img/cat.jpg',
    productCount: 2,
  );

  setUp(() {
    repo = MockProductRepository();
    cubit = CategoriesCubit(productRepository: repo);
  });

  tearDown(() => cubit.close());

  test('starts in loading', () {
    expect(cubit.state, const CategoriesState.loading());
  });

  test('load emits loaded with categories', () async {
    when(
      () => repo.getCategories(),
    ).thenAnswer((_) async => const Result.success([electronics]));

    await cubit.load();

    expect(cubit.state, const CategoriesState.loaded([electronics]));
    verify(() => repo.getCategories()).called(1);
  });

  test('load emits error when repo fails', () async {
    when(
      () => repo.getCategories(),
    ).thenAnswer((_) async => const Result.failure(Failure.server('down')));

    await cubit.load();

    expect(cubit.state, const CategoriesState.error(Failure.server('down')));
  });
}
