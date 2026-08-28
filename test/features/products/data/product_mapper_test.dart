import 'package:flutter_test/flutter_test.dart';
import 'package:vendo/features/products/data/mappers/product_mapper.dart';
import 'package:vendo/features/products/data/models/product_dto.dart';
import 'package:vendo/features/products/domain/entities/product.dart';

void main() {
  test('fromJson maps fields and first image', () {
    final dto = ProductDto.fromJson('headphones', {
      'name': 'Premium Headphones',
      'priceCents': 12900,
      'imageUrls': ['https://img/a.jpg', 'https://img/b.jpg'],
      'isFeatured': true,
    });

    expect(
      ProductMapper.toEntity(dto),
      const Product(
        id: 'headphones',
        name: 'Premium Headphones',
        priceCents: 12900,
        imageUrl: 'https://img/a.jpg',
      ),
    );
  });

  test('fromJson uses defaults when fields are missing', () {
    final dto = ProductDto.fromJson('empty', {});

    expect(
      ProductMapper.toEntity(dto),
      const Product(id: 'empty', name: '', priceCents: 0, imageUrl: ''),
    );
  });

  test('fromJson reads priceCents from num', () {
    final dto = ProductDto.fromJson('watch', {
      'name': 'Watch',
      'priceCents': 8500.0,
    });
    expect(dto.priceCents, 8500);
  });
}
