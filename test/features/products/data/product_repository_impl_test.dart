import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/exceptions.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/products/data/models/category_dto.dart';
import 'package:vendo/features/products/data/models/product_dto.dart';
import 'package:vendo/features/products/data/repositories/product_repository_impl.dart';
import 'package:vendo/features/products/domain/entities/category.dart';
import 'package:vendo/features/products/domain/entities/product.dart';

import '../../../helpers/mocks.dart';

void main() {
  late MockFirestoreProductDataSource dataSource;
  late ProductRepositoryImpl repo;

  setUp(() {
    dataSource = MockFirestoreProductDataSource();
    repo = ProductRepositoryImpl(dataSource);
  });

  test('getFeatured maps DTOs to entities', () async {
    when(() => dataSource.getFeatured()).thenAnswer(
      (_) async => [
        const ProductDto(
          id: 'headphones',
          name: 'Premium Headphones',
          priceCents: 12900,
          imageUrls: ['https://img/a.jpg'],
        ),
      ],
    );

    final result = await repo.getFeatured();

    result.when(
      success: (products) {
        expect(products, [
          const Product(
            id: 'headphones',
            name: 'Premium Headphones',
            priceCents: 12900,
            imageUrl: 'https://img/a.jpg',
          ),
        ]);
      },
      failure: (_) => fail('expected success'),
    );
  });

  test('ServerException maps to Failure.server', () async {
    when(
      () => dataSource.getFeatured(),
    ).thenThrow(const ServerException('Firebase not configured'));

    final result = await repo.getFeatured();

    expect(
      result,
      const Result<List<Product>>.failure(
        Failure.server('Firebase not configured'),
      ),
    );
  });

  test('PermissionException maps to Failure.permission', () async {
    when(
      () => dataSource.getFeatured(),
    ).thenThrow(const PermissionException('denied'));

    final result = await repo.getFeatured();

    expect(
      result,
      const Result<List<Product>>.failure(Failure.permission('denied')),
    );
  });

  test('getCategories maps DTOs to entities', () async {
    when(() => dataSource.getCategories()).thenAnswer(
      (_) async => [
        const CategoryDto(
          id: 'electronics',
          name: 'Electronics',
          imageUrl: 'https://img/cat.jpg',
          productCount: 2,
        ),
      ],
    );

    final result = await repo.getCategories();

    result.when(
      success: (categories) {
        expect(categories, [
          const Category(
            id: 'electronics',
            name: 'Electronics',
            imageUrl: 'https://img/cat.jpg',
            productCount: 2,
          ),
        ]);
      },
      failure: (_) => fail('expected success'),
    );
  });
}
