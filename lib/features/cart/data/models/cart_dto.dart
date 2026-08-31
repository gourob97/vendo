/// Firestore shape for one line under `carts/{uid}.items`.
class CartItemDto {
  const CartItemDto({
    required this.id,
    required this.productId,
    required this.variantId,
    required this.name,
    this.imageUrl = '',
    this.color,
    this.size,
    required this.unitPriceCents,
    required this.quantity,
  });

  final String id;
  final String productId;
  final String variantId;
  final String name;
  final String imageUrl;
  final String? color;
  final String? size;
  final int unitPriceCents;
  final int quantity;

  factory CartItemDto.fromJson(String id, Map<String, dynamic> json) {
    final productId = json['productId'] as String? ?? '';
    final variantId = json['variantId'] as String? ?? '';
    final resolvedId = id.trim().isEmpty
        ? '${productId}__$variantId'
        : id;
    return CartItemDto(
      id: resolvedId,
      productId: productId,
      variantId: variantId,
      name: json['name'] as String? ?? '',
      imageUrl: json['imageUrl'] as String? ?? '',
      color: _readOptionalString(json['color']),
      size: _readOptionalString(json['size']),
      unitPriceCents: _readInt(json['unitPriceCents']),
      quantity: _readInt(json['quantity']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'variantId': variantId,
      'name': name,
      'imageUrl': imageUrl,
      if (color != null) 'color': color,
      if (size != null) 'size': size,
      'unitPriceCents': unitPriceCents,
      'quantity': quantity,
    };
  }

  static String? _readOptionalString(Object? value) {
    if (value is! String) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  static int _readInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }
}

/// Firestore shape for `carts/{uid}`.
class CartDto {
  const CartDto({this.items = const {}});

  final Map<String, CartItemDto> items;

  factory CartDto.fromJson(Map<String, dynamic> json) {
    final raw = json['items'];
    if (raw is! Map) return const CartDto();
    final items = <String, CartItemDto>{};
    raw.forEach((key, value) {
      if (value is! Map) return;
      final lineId = key.toString();
      items[lineId] = CartItemDto.fromJson(
        lineId,
        Map<String, dynamic>.from(value),
      );
    });
    return CartDto(items: items);
  }
}
