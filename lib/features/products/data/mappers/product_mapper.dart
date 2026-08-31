import '../../domain/entities/product.dart';
import '../../domain/entities/product_detail.dart';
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

  static ProductDetail toDetail(ProductDto dto) {
    final variants = [
      for (var i = 0; i < dto.variants.length; i++)
        _toVariant(dto.id, dto.variants[i], i),
    ];
    return ProductDetail(
      id: dto.id,
      name: dto.name,
      description: dto.description,
      priceCents: dto.priceCents,
      compareAtPriceCents: dto.compareAtPriceCents,
      imageUrls: dto.imageUrls,
      variants: variants.isEmpty
          ? [ProductVariant(id: dto.id, stockQty: dto.stockQty)]
          : variants,
    );
  }

  static ProductVariant _toVariant(
    String productId,
    ProductVariantDto dto,
    int index,
  ) {
    final id = dto.id.trim();
    return ProductVariant(
      id: id.isEmpty ? '$productId-$index' : id,
      color: dto.color,
      size: dto.size,
      stockQty: dto.stockQty,
      priceCents: dto.priceCents,
    );
  }
}
