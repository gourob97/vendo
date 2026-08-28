import '../../domain/entities/category.dart';
import '../models/category_dto.dart';

abstract final class CategoryMapper {
  static Category toEntity(CategoryDto dto) {
    return Category(
      id: dto.id,
      name: dto.name,
      imageUrl: dto.imageUrl,
      productCount: dto.productCount,
    );
  }
}
