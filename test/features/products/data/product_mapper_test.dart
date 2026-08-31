import 'package:flutter_test/flutter_test.dart';
import 'package:vendo/features/products/data/mappers/product_mapper.dart';
import 'package:vendo/features/products/data/models/product_dto.dart';
import 'package:vendo/features/products/domain/entities/product.dart';
import 'package:vendo/features/products/domain/entities/product_detail.dart';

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

  test('toDetail maps extra fields and variants', () {
    final dto = ProductDto.fromJson('headphones', {
      'name': 'Premium Headphones',
      'priceCents': 12900,
      'compareAtPriceCents': 15900,
      'description': 'Wireless ANC',
      'imageUrls': ['https://img/a.jpg', 'https://img/b.jpg'],
      'variants': [
        {'id': 'hp-black', 'color': 'Black', 'stockQty': 18},
        {'id': 'hp-navy', 'color': 'Navy', 'stockQty': 0},
      ],
    });

    expect(
      ProductMapper.toDetail(dto),
      const ProductDetail(
        id: 'headphones',
        name: 'Premium Headphones',
        description: 'Wireless ANC',
        priceCents: 12900,
        compareAtPriceCents: 15900,
        imageUrls: ['https://img/a.jpg', 'https://img/b.jpg'],
        variants: [
          ProductVariant(id: 'hp-black', color: 'Black', stockQty: 18),
          ProductVariant(id: 'hp-navy', color: 'Navy', stockQty: 0),
        ],
      ),
    );
  });

  test('toDetail synthesizes a variant when none are stored', () {
    final dto = ProductDto.fromJson('cable', {
      'name': 'HDMI Cable',
      'priceCents': 1200,
      'stockQty': 50,
      'imageUrls': ['https://img/c.jpg'],
    });

    expect(
      ProductMapper.toDetail(dto),
      const ProductDetail(
        id: 'cable',
        name: 'HDMI Cable',
        priceCents: 1200,
        imageUrls: ['https://img/c.jpg'],
        variants: [ProductVariant(id: 'cable', stockQty: 50)],
      ),
    );
  });
}
