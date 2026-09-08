import 'package:flutter_test/flutter_test.dart';
import 'package:vendo/features/products/domain/entities/product_filter.dart';

void main() {
  test('applied full range stores real 0-500 dollar bounds', () {
    expect(
      ProductFilter.applied(minDollars: 0, maxDollars: 500),
      const ProductFilter(minPriceCents: 0, maxPriceCents: 50000),
    );
  });

  test('applied clamps and converts dollars to cents', () {
    expect(
      ProductFilter.applied(
        categoryId: ' fashion ',
        minDollars: 25,
        maxDollars: 200,
      ),
      const ProductFilter(
        categoryId: 'fashion',
        minPriceCents: 2500,
        maxPriceCents: 20000,
      ),
    );
  });

  test('withoutPrice keeps category', () {
    expect(
      const ProductFilter(
        categoryId: 'fashion',
        minPriceCents: 2500,
        maxPriceCents: 20000,
      ).withoutPrice(),
      const ProductFilter(categoryId: 'fashion'),
    );
  });
}
