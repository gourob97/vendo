/// One Firestore page of product DTOs. [nextCursor] stays a document id.
class ProductDtoPage {
  const ProductDtoPage({required this.items, this.nextCursor});

  final List<ProductDto> items;
  final String? nextCursor;
}

/// SKU row under `products/{id}.variants`.
class ProductVariantDto {
  const ProductVariantDto({
    required this.id,
    this.color,
    this.size,
    this.stockQty = 0,
    this.priceCents,
  });

  final String id;
  final String? color;
  final String? size;
  final int stockQty;
  final int? priceCents;

  factory ProductVariantDto.fromJson(Map<String, dynamic> json) {
    return ProductVariantDto(
      id: json['id'] as String? ?? '',
      color: _readOptionalString(json['color']),
      size: _readOptionalString(json['size']),
      stockQty: ProductDto._readInt(json['stockQty']),
      priceCents: ProductDto._readOptionalPositiveInt(json['priceCents']),
    );
  }

  static String? _readOptionalString(Object? value) {
    if (value is! String) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}

/// Firestore shape for `products/{id}`.
class ProductDto {
  const ProductDto({
    required this.id,
    required this.name,
    required this.priceCents,
    required this.imageUrls,
    this.description = '',
    this.compareAtPriceCents,
    this.stockQty = 0,
    this.featuredSortOrder = 0,
    this.variants = const [],
  });

  final String id;
  final String name;
  final int priceCents;
  final List<String> imageUrls;
  final String description;
  final int? compareAtPriceCents;
  final int stockQty;
  final int featuredSortOrder;
  final List<ProductVariantDto> variants;

  factory ProductDto.fromJson(String id, Map<String, dynamic> json) {
    return ProductDto(
      id: id,
      name: json['name'] as String? ?? '',
      priceCents: _readInt(json['priceCents']),
      imageUrls: _readStringList(json['imageUrls']),
      description: json['description'] as String? ?? '',
      compareAtPriceCents: _readOptionalPositiveInt(
        json['compareAtPriceCents'],
      ),
      stockQty: _readInt(json['stockQty']),
      featuredSortOrder: _readInt(json['featuredSortOrder']),
      variants: _readVariants(json['variants']),
    );
  }

  static int _readInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  static int? _readOptionalPositiveInt(Object? value) {
    if (value == null) return null;
    final parsed = _readInt(value);
    return parsed > 0 ? parsed : null;
  }

  static List<String> _readStringList(Object? value) {
    if (value is! List) return const [];
    return value.map((e) => e.toString()).toList();
  }

  static List<ProductVariantDto> _readVariants(Object? value) {
    if (value is! List) return const [];
    return [
      for (final item in value)
        if (item is Map<String, dynamic>) ProductVariantDto.fromJson(item),
    ];
  }
}
