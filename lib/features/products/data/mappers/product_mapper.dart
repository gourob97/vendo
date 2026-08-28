import '../../domain/entities/product.dart';
import '../models/product_dto.dart';

abstract final class ProductMapper {
  static Product toEntity(ProductDto dto) {
    return Product(
      id: dto.id,
      name: dto.name,
      priceCents: dto.priceCents,
      imageUrl: dto.imageUrls.isEmpty ? '' : dto.imageUrls.first,
    );
  }
}
