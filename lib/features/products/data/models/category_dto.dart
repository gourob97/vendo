/// Firestore shape for `categories/{id}`.
class CategoryDto {
  const CategoryDto({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.productCount,
  });

  final String id;
  final String name;
  final String imageUrl;
  final int productCount;

  factory CategoryDto.fromJson(String id, Map<String, dynamic> json) {
    return CategoryDto(
      id: id,
      name: json['name'] as String? ?? '',
      imageUrl: json['imageUrl'] as String? ?? '',
      productCount: _readInt(json['productCount']),
    );
  }

  static int _readInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }
}
