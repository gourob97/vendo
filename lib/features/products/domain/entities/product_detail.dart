import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_detail.freezed.dart';

/// One purchasable SKU under a [ProductDetail].
@freezed
sealed class ProductVariant with _$ProductVariant {
  const factory ProductVariant({
    required String id,
    String? color,
    String? size,
    @Default(0) int stockQty,
    int? priceCents,
  }) = _ProductVariant;
}

/// Full catalog item for the detail screen — never a Firestore document.
@freezed
sealed class ProductDetail with _$ProductDetail {
  const ProductDetail._();

  const factory ProductDetail({
    required String id,
    required String name,
    @Default('') String description,
    required int priceCents,
    int? compareAtPriceCents,
    required List<String> imageUrls,
    required List<ProductVariant> variants,
  }) = _ProductDetail;

  int priceFor(ProductVariant variant) => variant.priceCents ?? priceCents;

  List<String> get colors {
    final seen = <String>{};
    final result = <String>[];
    for (final variant in variants) {
      final color = variant.color;
      if (color == null || color.isEmpty || !seen.add(color)) continue;
      result.add(color);
    }
    return result;
  }

  List<String> get sizes {
    final seen = <String>{};
    final result = <String>[];
    for (final variant in variants) {
      final size = variant.size;
      if (size == null || size.isEmpty || !seen.add(size)) continue;
      result.add(size);
    }
    return result;
  }

  bool isColorOutOfStock(String color) {
    final matches = variants.where((v) => v.color == color);
    if (matches.isEmpty) return true;
    return matches.every((v) => v.stockQty <= 0);
  }

  bool isSizeOutOfStock(String size, {String? selectedColor}) {
    final matches = variants.where((v) {
      if (v.size != size) return false;
      if (selectedColor == null || selectedColor.isEmpty) return true;
      return v.color == selectedColor;
    });
    if (matches.isEmpty) return true;
    return matches.every((v) => v.stockQty <= 0);
  }
}
