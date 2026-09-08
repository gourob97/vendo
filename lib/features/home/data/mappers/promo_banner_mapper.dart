import '../../domain/entities/promo_banner.dart';
import '../models/promo_banner_dto.dart';

abstract final class PromoBannerMapper {
  static PromoBanner toEntity(PromoBannerDto dto) {
    return PromoBanner(
      id: dto.id,
      title: dto.title,
      subtitle: dto.subtitle,
      imageUrl: dto.imageUrl,
      sortOrder: dto.sortOrder,
      categoryId: dto.categoryId,
      productId: dto.productId,
    );
  }
}
