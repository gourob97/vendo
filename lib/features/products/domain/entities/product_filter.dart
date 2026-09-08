/// Catalog filters (5.2–5.4). Session-only — not persisted.
class ProductFilter {
  const ProductFilter({
    this.categoryId,
    this.minPriceCents,
    this.maxPriceCents,
  });

  static const empty = ProductFilter();

  /// Slider / sheet bounds from UI_SPECS §5.3.
  static const int minDollars = 0;
  static const int maxDollars = 500;

  final String? categoryId;
  final int? minPriceCents;
  final int? maxPriceCents;

  bool get isActive =>
      hasCategory || minPriceCents != null || maxPriceCents != null;

  bool get hasCategory {
    final id = categoryId;
    return id != null && id.isNotEmpty;
  }

  bool get hasPriceBounds => minPriceCents != null || maxPriceCents != null;

  int get minDollarsOrDefault =>
      minPriceCents != null ? minPriceCents! ~/ 100 : minDollars;

  int get maxDollarsOrDefault =>
      maxPriceCents != null ? maxPriceCents! ~/ 100 : maxDollars;

  /// Full $0–$500 span is a real bound (max $500 excludes higher prices).
  /// Clear / chip X is what removes the price filter.
  factory ProductFilter.applied({
    String? categoryId,
    required int minDollars,
    required int maxDollars,
  }) {
    final id = categoryId?.trim();
    final min = minDollars
        .clamp(ProductFilter.minDollars, ProductFilter.maxDollars)
        .toInt();
    final max = maxDollars
        .clamp(ProductFilter.minDollars, ProductFilter.maxDollars)
        .toInt();
    final lo = min <= max ? min : max;
    final hi = min <= max ? max : min;
    return ProductFilter(
      categoryId: (id == null || id.isEmpty) ? null : id,
      minPriceCents: lo * 100,
      maxPriceCents: hi * 100,
    );
  }

  ProductFilter withoutCategory() =>
      ProductFilter(minPriceCents: minPriceCents, maxPriceCents: maxPriceCents);

  ProductFilter withoutPrice() => ProductFilter(categoryId: categoryId);

  String? get priceChipLabel {
    final min = minPriceCents;
    final max = maxPriceCents;
    if (min == null && max == null) return null;
    if (min != null && max != null) {
      return '\$${min ~/ 100}–\$${max ~/ 100}';
    }
    if (min != null) return '\$${min ~/ 100}+';
    return 'Up to \$${max! ~/ 100}';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is ProductFilter &&
            other.categoryId == categoryId &&
            other.minPriceCents == minPriceCents &&
            other.maxPriceCents == maxPriceCents;
  }

  @override
  int get hashCode => Object.hash(categoryId, minPriceCents, maxPriceCents);
}
