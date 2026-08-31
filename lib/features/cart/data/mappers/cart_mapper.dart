import '../../domain/entities/cart.dart';
import '../models/cart_dto.dart';

abstract final class CartMapper {
  static Cart toEntity(CartDto dto) {
    final items = [
      for (final item in dto.items.values) toItem(item),
    ]..sort((a, b) {
        final byName = a.name.compareTo(b.name);
        if (byName != 0) return byName;
        return a.id.compareTo(b.id);
      });
    return Cart(items: items);
  }

  static CartItem toItem(CartItemDto dto) {
    return CartItem(
      id: dto.id,
      productId: dto.productId,
      variantId: dto.variantId,
      name: dto.name,
      imageUrl: dto.imageUrl,
      color: dto.color,
      size: dto.size,
      unitPriceCents: dto.unitPriceCents,
      quantity: dto.quantity,
    );
  }

  static CartItemDto toDto(CartItem item) {
    final id = item.id.isEmpty
        ? CartItem.lineIdFor(item.productId, item.variantId)
        : item.id;
    return CartItemDto(
      id: id,
      productId: item.productId,
      variantId: item.variantId,
      name: item.name,
      imageUrl: item.imageUrl,
      color: item.color,
      size: item.size,
      unitPriceCents: item.unitPriceCents,
      quantity: item.quantity,
    );
  }
}
