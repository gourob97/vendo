/// One Firestore page of product DTOs. [nextCursor] stays a document id.
class ProductDtoPage {
  const ProductDtoPage({required this.items, this.nextCursor});

  final List<ProductDto> items;
  final String? nextCursor;
}

/// Firestore shape for `products/{id}`.
class ProductDto {
  const ProductDto({
    required this.id,
    required this.name,
    required this.priceCents,
    required this.imageUrls,
  });

  final String id;
  final String name;
  final int priceCents;
  final List<String> imageUrls;

  factory ProductDto.fromJson(String id, Map<String, dynamic> json) {
    return ProductDto(
      id: id,
      name: json['name'] as String? ?? '',
      priceCents: _readInt(json['priceCents']),
      imageUrls: _readStringList(json['imageUrls']),
    );
  }

  static int _readInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  static List<String> _readStringList(Object? value) {
    if (value is! List) return const [];
    return value.map((e) => e.toString()).toList();
  }
}
