import 'package:freezed_annotation/freezed_annotation.dart';

import 'product.dart';

part 'product_page.freezed.dart';

/// One catalog page — [nextCursor] is the last product id, or null if no more.
@freezed
sealed class ProductPage with _$ProductPage {
  const factory ProductPage({
    required List<Product> items,
    String? nextCursor,
  }) = _ProductPage;
}
