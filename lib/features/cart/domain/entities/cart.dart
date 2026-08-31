import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart.freezed.dart';

/// One line in the cart — snapshot of catalog fields at add time.
@freezed
sealed class CartItem with _$CartItem {
  const CartItem._();

  const factory CartItem({
    required String id,
    required String productId,
    required String variantId,
    required String name,
    @Default('') String imageUrl,
    String? color,
    String? size,
    required int unitPriceCents,
    required int quantity,
  }) = _CartItem;

  static String lineIdFor(String productId, String variantId) =>
      '${productId}__$variantId';

  int get lineTotalCents => unitPriceCents * quantity;

  /// e.g. "Size M · Black". Empty when the variant has no labels.
  String get variantLabel {
    final sizeLabel = size?.trim();
    final colorLabel = color?.trim();
    final parts = <String>[
      if (sizeLabel != null && sizeLabel.isNotEmpty) 'Size $sizeLabel',
      if (colorLabel != null && colorLabel.isNotEmpty) colorLabel,
    ];
    return parts.join(' · ');
  }
}

/// The signed-in user's cart — never a Firestore document.
@freezed
sealed class Cart with _$Cart {
  const Cart._();

  const factory Cart({
    @Default([]) List<CartItem> items,
  }) = _Cart;

  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);

  int get subtotalCents =>
      items.fold(0, (sum, item) => sum + item.lineTotalCents);
}
