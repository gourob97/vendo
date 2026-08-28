import 'package:freezed_annotation/freezed_annotation.dart';

part 'category.freezed.dart';

/// Catalog category in the domain — never a Firestore document.
@freezed
sealed class Category with _$Category {
  const factory Category({
    required String id,
    required String name,
    required String imageUrl,
    required int productCount,
  }) = _Category;
}
