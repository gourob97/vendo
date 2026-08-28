import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/home/presentation/cubit/home_cubit.dart';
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

  setUp(() {
    repo = MockProductRepository();
    cubit = HomeCubit(productRepository: repo);
  });

  tearDown(() => cubit.close());

  test('starts in loading', () {
    expect(cubit.state, const HomeState.loading());
  });

  test('load emits loaded with featured products', () async {
    when(
      () => repo.getFeatured(),
    ).thenAnswer((_) async => const Result.success([headphones]));

    await cubit.load();

    expect(cubit.state, const HomeState.loaded([headphones]));
    verify(() => repo.getFeatured()).called(1);
  });

  test('load emits error when repo fails', () async {
    when(
      () => repo.getFeatured(),
    ).thenAnswer((_) async => const Result.failure(Failure.server('down')));

    await cubit.load();

    expect(cubit.state, const HomeState.error(Failure.server('down')));
  });
}
