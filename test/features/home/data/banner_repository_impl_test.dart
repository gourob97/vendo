import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/exceptions.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/home/data/models/promo_banner_dto.dart';
import 'package:vendo/features/home/data/repositories/banner_repository_impl.dart';
import 'package:vendo/features/home/domain/entities/promo_banner.dart';

import '../../../helpers/mocks.dart';

void main() {
  late MockFirestoreBannerDataSource dataSource;
  late BannerRepositoryImpl repo;

  setUp(() {
    dataSource = MockFirestoreBannerDataSource();
    repo = BannerRepositoryImpl(dataSource);
  });

  test('getBanners maps DTOs to entities', () async {
    when(() => dataSource.getBanners()).thenAnswer(
      (_) async => [
        const PromoBannerDto(
          id: 'summer-sale',
          title: 'Summer Sale',
          subtitle: '30% OFF',
          imageUrl: 'https://img/banner.jpg',
          sortOrder: 1,
          categoryId: 'electronics',
        ),
      ],
    );

    final result = await repo.getBanners();

    result.when(
      success: (banners) {
        expect(banners, [
          const PromoBanner(
            id: 'summer-sale',
            title: 'Summer Sale',
            subtitle: '30% OFF',
            imageUrl: 'https://img/banner.jpg',
            sortOrder: 1,
            categoryId: 'electronics',
          ),
        ]);
      },
      failure: (_) => fail('expected success'),
    );
  });

  test('ServerException maps to Failure.server', () async {
    when(
      () => dataSource.getBanners(),
    ).thenThrow(const ServerException('Firebase not configured'));

    final result = await repo.getBanners();

    expect(
      result,
      const Result<List<PromoBanner>>.failure(
        Failure.server('Firebase not configured'),
      ),
    );
  });
}
