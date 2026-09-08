import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/home/domain/entities/promo_banner.dart';
import 'package:vendo/features/home/presentation/cubit/home_cubit.dart';
import 'package:vendo/features/products/domain/entities/category.dart';
import 'package:vendo/features/products/domain/entities/product.dart';

import '../../../../helpers/mocks.dart';

void main() {
  late MockProductRepository productRepo;
  late MockBannerRepository bannerRepo;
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

  const summerSale = PromoBanner(
    id: 'summer-sale',
    title: 'Summer Sale',
    subtitle: '30% OFF',
    imageUrl: 'https://img/banner.jpg',
    sortOrder: 1,
    categoryId: 'electronics',
  );

  setUp(() {
    productRepo = MockProductRepository();
    bannerRepo = MockBannerRepository();
    cubit = HomeCubit(
      productRepository: productRepo,
      bannerRepository: bannerRepo,
    );
    when(
      () => productRepo.getCategories(),
    ).thenAnswer((_) async => const Result.success([electronics]));
    when(
      () => bannerRepo.getBanners(),
    ).thenAnswer((_) async => const Result.success([summerSale]));
  });

  tearDown(() => cubit.close());

  test('starts in loading', () {
    expect(cubit.state, const HomeState.loading());
  });

  test('load emits loaded with featured, categories, and banners', () async {
    when(
      () => productRepo.getFeatured(),
    ).thenAnswer((_) async => const Result.success([headphones]));

    await cubit.load();

    expect(
      cubit.state,
      const HomeState.loaded([headphones], [electronics], [summerSale]),
    );
    verify(() => productRepo.getFeatured()).called(1);
    verify(() => productRepo.getCategories()).called(1);
    verify(() => bannerRepo.getBanners()).called(1);
  });

  test('load emits error when featured fails', () async {
    when(
      () => productRepo.getFeatured(),
    ).thenAnswer((_) async => const Result.failure(Failure.server('down')));

    await cubit.load();

    expect(cubit.state, const HomeState.error(Failure.server('down')));
  });

  test('load emits error when categories fail', () async {
    when(
      () => productRepo.getFeatured(),
    ).thenAnswer((_) async => const Result.success([headphones]));
    when(() => productRepo.getCategories()).thenAnswer(
      (_) async => const Result.failure(Failure.permission('denied')),
    );

    await cubit.load();

    expect(cubit.state, const HomeState.error(Failure.permission('denied')));
  });

  test('load hides banners when the banner fetch fails', () async {
    when(
      () => productRepo.getFeatured(),
    ).thenAnswer((_) async => const Result.success([headphones]));
    when(
      () => bannerRepo.getBanners(),
    ).thenAnswer((_) async => const Result.failure(Failure.server('banners')));

    await cubit.load();

    expect(
      cubit.state,
      const HomeState.loaded([headphones], [electronics], []),
    );
  });

  test('refresh updates loaded content without emitting loading', () async {
    when(
      () => productRepo.getFeatured(),
    ).thenAnswer((_) async => const Result.success([headphones]));

    await cubit.load();

    const refreshed = PromoBanner(
      id: 'fashion-edit',
      title: 'New Season',
      imageUrl: 'https://img/fashion.jpg',
      sortOrder: 2,
      categoryId: 'fashion',
    );
    when(
      () => bannerRepo.getBanners(),
    ).thenAnswer((_) async => const Result.success([refreshed]));

    final states = <HomeState>[];
    final sub = cubit.stream.listen(states.add);
    await cubit.refresh();
    await sub.cancel();

    expect(states.whereType<HomeLoading>(), isEmpty);
    expect(
      cubit.state,
      const HomeState.loaded([headphones], [electronics], [refreshed]),
    );
    verify(() => bannerRepo.getBanners()).called(2);
  });

  test('refresh failure keeps previous loaded and sets refreshFailure', () async {
    when(
      () => productRepo.getFeatured(),
    ).thenAnswer((_) async => const Result.success([headphones]));

    await cubit.load();
    when(
      () => productRepo.getFeatured(),
    ).thenAnswer((_) async => const Result.failure(Failure.network('offline')));

    await cubit.refresh();

    expect(
      cubit.state,
      const HomeState.loaded(
        [headphones],
        [electronics],
        [summerSale],
        refreshFailure: Failure.network('offline'),
      ),
    );
  });

  test('refresh clears refreshFailure so the same error can snackbar again', () async {
    when(
      () => productRepo.getFeatured(),
    ).thenAnswer((_) async => const Result.success([headphones]));

    await cubit.load();
    when(
      () => productRepo.getFeatured(),
    ).thenAnswer((_) async => const Result.failure(Failure.network('offline')));

    await cubit.refresh();

    final states = <HomeState>[];
    final sub = cubit.stream.listen(states.add);
    await cubit.refresh();
    await sub.cancel();

    expect(
      states.first,
      const HomeState.loaded([headphones], [electronics], [summerSale]),
    );
    expect(
      cubit.state,
      const HomeState.loaded(
        [headphones],
        [electronics],
        [summerSale],
        refreshFailure: Failure.network('offline'),
      ),
    );
  });

  test('refresh keeps previous banners when the banner fetch fails', () async {
    when(
      () => productRepo.getFeatured(),
    ).thenAnswer((_) async => const Result.success([headphones]));

    await cubit.load();
    when(
      () => bannerRepo.getBanners(),
    ).thenAnswer((_) async => const Result.failure(Failure.server('banners')));

    await cubit.refresh();

    expect(
      cubit.state,
      const HomeState.loaded([headphones], [electronics], [summerSale]),
    );
  });
}
