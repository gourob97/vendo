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
import 'package:vendo/features/products/domain/entities/product_detail.dart';
import 'package:vendo/features/products/domain/entities/product_page.dart';
import 'package:vendo/features/products/domain/entities/product_sort.dart';
import 'package:vendo/features/products/domain/entities/product_filter.dart';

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

  test('getByCategory maps a page of DTOs to entities', () async {
    when(() => dataSource.getByCategory('electronics')).thenAnswer(
      (_) async => const ProductDtoPage(
        items: [
          ProductDto(
            id: 'headphones',
            name: 'Premium Headphones',
            priceCents: 12900,
            imageUrls: ['https://img/a.jpg'],
          ),
        ],
        nextCursor: 'headphones',
      ),
    );

    final result = await repo.getByCategory('electronics');

    result.when(
      success: (page) {
        expect(
          page,
          const ProductPage(
            items: [
              Product(
                id: 'headphones',
                name: 'Premium Headphones',
                priceCents: 12900,
                imageUrl: 'https://img/a.jpg',
              ),
            ],
            nextCursor: 'headphones',
          ),
        );
      },
      failure: (_) => fail('expected success'),
    );
  });

  test('getByCategory maps ServerException to Failure.server', () async {
    when(
      () => dataSource.getByCategory('electronics', startAfterId: 'cursor'),
    ).thenThrow(const ServerException('down'));

    final result = await repo.getByCategory(
      'electronics',
      startAfterId: 'cursor',
    );

    expect(result, const Result<ProductPage>.failure(Failure.server('down')));
  });

  test('getByCategory forwards sort to the data source', () async {
    when(
      () => dataSource.getByCategory(
        'electronics',
        sort: ProductSort.priceHighLow,
      ),
    ).thenAnswer((_) async => const ProductDtoPage(items: []));

    await repo.getByCategory('electronics', sort: ProductSort.priceHighLow);

    verify(
      () => dataSource.getByCategory(
        'electronics',
        sort: ProductSort.priceHighLow,
      ),
    ).called(1);
  });

  test('getByCategory forwards filter to the data source', () async {
    const filter = ProductFilter(minPriceCents: 2000, maxPriceCents: 8000);
    when(
      () => dataSource.getByCategory(
        'electronics',
        sort: ProductSort.newest,
        filter: filter,
      ),
    ).thenAnswer((_) async => const ProductDtoPage(items: []));

    await repo.getByCategory('electronics', filter: filter);

    verify(
      () => dataSource.getByCategory(
        'electronics',
        sort: ProductSort.newest,
        filter: filter,
      ),
    ).called(1);
  });

  test('getByCategory maps NotFoundException to Failure.notFound', () async {
    when(
      () => dataSource.getByCategory('electronics', startAfterId: 'cursor'),
    ).thenThrow(const NotFoundException('Product cursor not found'));

    final result = await repo.getByCategory(
      'electronics',
      startAfterId: 'cursor',
    );

    expect(
      result,
      const Result<ProductPage>.failure(
        Failure.notFound('Product cursor not found'),
      ),
    );
  });

  test('getById maps a DTO to ProductDetail', () async {
    when(() => dataSource.getById('headphones')).thenAnswer(
      (_) async => const ProductDto(
        id: 'headphones',
        name: 'Premium Headphones',
        priceCents: 12900,
        imageUrls: ['https://img/a.jpg'],
        description: 'Wireless ANC',
        variants: [
          ProductVariantDto(id: 'hp-black', color: 'Black', stockQty: 18),
        ],
      ),
    );

    final result = await repo.getById('headphones');

    result.when(
      success: (detail) {
        expect(
          detail,
          const ProductDetail(
            id: 'headphones',
            name: 'Premium Headphones',
            description: 'Wireless ANC',
            priceCents: 12900,
            imageUrls: ['https://img/a.jpg'],
            variants: [
              ProductVariant(id: 'hp-black', color: 'Black', stockQty: 18),
            ],
          ),
        );
      },
      failure: (_) => fail('expected success'),
    );
  });

  test('getById maps NotFoundException to Failure.notFound', () async {
    when(
      () => dataSource.getById('missing'),
    ).thenThrow(const NotFoundException('Product not found'));

    final result = await repo.getById('missing');

    expect(
      result,
      const Result<ProductDetail>.failure(
        Failure.notFound('Product not found'),
      ),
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

  test('search maps DTOs to entities', () async {
    when(() => dataSource.search('earbuds')).thenAnswer(
      (_) async => [
        const ProductDto(
          id: 'wireless-earbuds',
          name: 'Wireless Earbuds',
          priceCents: 7900,
          imageUrls: ['https://img/e.jpg'],
        ),
      ],
    );

    final result = await repo.search('earbuds');

    result.when(
      success: (products) {
        expect(products, [
          const Product(
            id: 'wireless-earbuds',
            name: 'Wireless Earbuds',
            priceCents: 7900,
            imageUrl: 'https://img/e.jpg',
          ),
        ]);
      },
      failure: (_) => fail('expected success'),
    );
  });

  test('search maps ServerException to Failure.server', () async {
    when(
      () => dataSource.search('earbuds'),
    ).thenThrow(const ServerException('down'));

    final result = await repo.search('earbuds');

    expect(result, const Result<List<Product>>.failure(Failure.server('down')));
  });

  test('search forwards filter to the data source', () async {
    const filter = ProductFilter(categoryId: 'electronics');
    when(
      () => dataSource.search('earbuds', filter: filter),
    ).thenAnswer((_) async => const []);

    await repo.search('earbuds', filter: filter);

    verify(() => dataSource.search('earbuds', filter: filter)).called(1);
  });
}
