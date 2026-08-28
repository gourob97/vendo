import 'package:freezed_annotation/freezed_annotation.dart';

part 'product.freezed.dart';

/// Catalog item in the domain — never a Firestore document.
@freezed
sealed class Product with _$Product {
  const factory Product({
    required String id,
    required String name,
    required int priceCents,
    required String imageUrl,
  }) = _Product;
}
