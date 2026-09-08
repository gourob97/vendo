/// Firestore shape for `banners/{id}`.
class PromoBannerDto {
  const PromoBannerDto({
    required this.id,
    required this.title,
    required this.imageUrl,
    this.subtitle,
    this.sortOrder = 0,
    this.categoryId,
    this.productId,
  });

  final String id;
  final String title;
  final String? subtitle;
  final String imageUrl;
  final int sortOrder;
  final String? categoryId;
  final String? productId;

  factory PromoBannerDto.fromJson(String id, Map<String, dynamic> json) {
    return PromoBannerDto(
      id: id,
      title: json['title'] as String? ?? '',
      subtitle: _readOptionalString(json['subtitle']),
      imageUrl: json['imageUrl'] as String? ?? '',
      sortOrder: _readInt(json['sortOrder']),
      categoryId: _readOptionalString(json['categoryId']),
      productId: _readOptionalString(json['productId']),
    );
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
