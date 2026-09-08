import 'package:flutter_test/flutter_test.dart';
import 'package:vendo/features/home/domain/entities/promo_banner.dart';
import 'package:vendo/features/products/domain/entities/category.dart';

void main() {
  test('isTappable when categoryId is set', () {
    const banner = PromoBanner(
      id: 'a',
      title: 'Sale',
      imageUrl: 'https://img',
      categoryId: 'electronics',
    );
    expect(banner.hasCategoryTarget, isTrue);
    expect(banner.isTappable, isTrue);
  });

  test('isTappable when productId is set', () {
    const banner = PromoBanner(
      id: 'a',
      title: 'Sale',
      imageUrl: 'https://img',
      productId: 'premium-headphones',
    );
    expect(banner.hasProductTarget, isTrue);
    expect(banner.isTappable, isTrue);
  });

  test('blank ids are not tappable', () {
    const banner = PromoBanner(
      id: 'a',
      title: 'Sale',
      imageUrl: 'https://img',
      categoryId: '',
      productId: '  ',
    );
    expect(banner.isTappable, isFalse);
  });

  test('categoryTitle uses the category display name', () {
    const banner = PromoBanner(
      id: 'summer-sale',
      title: 'Summer Sale',
      imageUrl: 'https://img',
      categoryId: 'electronics',
    );
    const electronics = Category(
      id: 'electronics',
      name: 'Electronics',
      imageUrl: 'https://img/cat.jpg',
      productCount: 2,
    );

    expect(banner.categoryTitle([electronics]), 'Electronics');
  });

  test('categoryTitle is null when the id is missing from the list', () {
    const banner = PromoBanner(
      id: 'summer-sale',
      title: 'Summer Sale',
      imageUrl: 'https://img',
      categoryId: 'electronics',
    );

    expect(banner.categoryTitle(const []), isNull);
  });
}
