import 'package:flutter_test/flutter_test.dart';
import 'package:vendo/features/products/data/mappers/category_mapper.dart';
import 'package:vendo/features/products/data/models/category_dto.dart';
import 'package:vendo/features/products/domain/entities/category.dart';

void main() {
  test('fromJson maps fields', () {
    final dto = CategoryDto.fromJson('electronics', {
      'name': 'Electronics',
      'imageUrl': 'https://img/cat.jpg',
      'productCount': 2,
      'sortOrder': 1,
    });

    expect(
      CategoryMapper.toEntity(dto),
      const Category(
        id: 'electronics',
        name: 'Electronics',
        imageUrl: 'https://img/cat.jpg',
        productCount: 2,
      ),
    );
  });

  test('fromJson uses defaults when fields are missing', () {
    final dto = CategoryDto.fromJson('empty', {});

    expect(
      CategoryMapper.toEntity(dto),
      const Category(id: 'empty', name: '', imageUrl: '', productCount: 0),
    );
  });

  test('fromJson reads productCount from num', () {
    final dto = CategoryDto.fromJson('fashion', {'productCount': 1.0});
    expect(dto.productCount, 1);
  });
}
