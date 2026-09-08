import 'package:flutter_test/flutter_test.dart';
import 'package:vendo/features/products/data/datasources/firestore_product_datasource.dart';
import 'package:vendo/features/products/domain/entities/product_sort.dart';

void main() {
  test('newest without price bounds orders by createdAt', () {
    final order = productListOrderBy(ProductSort.newest, hasPriceBounds: false);
    expect(order.field, 'createdAt');
    expect(order.descending, isTrue);
  });

  test('newest with price bounds orders by priceCents ascending', () {
    final order = productListOrderBy(ProductSort.newest, hasPriceBounds: true);
    expect(order.field, 'priceCents');
    expect(order.descending, isFalse);
  });

  test('price high-low with bounds stays descending', () {
    final order = productListOrderBy(
      ProductSort.priceHighLow,
      hasPriceBounds: true,
    );
    expect(order.field, 'priceCents');
    expect(order.descending, isTrue);
  });
}
