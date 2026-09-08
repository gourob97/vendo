import '../../../products/domain/entities/category.dart';

/// Home promotional slide (2.3) — never a Firestore document.
class PromoBanner {
  const PromoBanner({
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

  bool get hasCategoryTarget {
    final id = categoryId?.trim();
    return id != null && id.isNotEmpty;
  }

  bool get hasProductTarget {
    final id = productId?.trim();
    return id != null && id.isNotEmpty;
  }

  bool get isTappable => hasCategoryTarget || hasProductTarget;

  /// Display name for Shop Now → category list. Null falls back to the id.
  String? categoryTitle(List<Category> categories) {
    final id = categoryId?.trim();
    if (id == null || id.isEmpty) return null;
    for (final category in categories) {
      if (category.id == id) return category.name;
    }
    return null;
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is PromoBanner &&
            other.id == id &&
            other.title == title &&
            other.subtitle == subtitle &&
            other.imageUrl == imageUrl &&
            other.sortOrder == sortOrder &&
            other.categoryId == categoryId &&
            other.productId == productId;
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    subtitle,
    imageUrl,
    sortOrder,
    categoryId,
    productId,
  );
}
