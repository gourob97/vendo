import '../../../../core/error/result.dart';
import '../entities/category.dart';
import '../entities/product.dart';
import '../entities/product_detail.dart';
import '../entities/product_filter.dart';
import '../entities/product_page.dart';
import '../entities/product_sort.dart';

/// Catalog reads. Writes stay server-side / console (Firestore rules deny client writes).
abstract class ProductRepository {
  /// Featured products for Home (2.1). Empty list is success, not an error.
  Future<Result<List<Product>>> getFeatured();

  /// Active categories for Home shortcuts (2.2) and the Categories tab (3.1).
  /// Empty list is success, not an error. Order is [sortOrder] from Firestore.
  Future<Result<List<Category>>> getCategories();

  /// Products in [categoryId], 20 per page. Empty [items] is success.
  /// Pass [startAfterId] from the previous [ProductPage.nextCursor].
  /// [sort] is applied in Firestore (`orderBy`); default is newest.
  /// [filter] price bounds (5.3) are applied in Firestore; category on this
  /// API is the [categoryId] argument (list is already aisle-scoped).
  Future<Result<ProductPage>> getByCategory(
    String categoryId, {
    String? startAfterId,
    ProductSort sort = ProductSort.newest,
    ProductFilter filter = ProductFilter.empty,
  });

  /// One product for detail (4.x). Missing doc is [Failure.notFound].
  Future<Result<ProductDetail>> getById(String id);

  /// Name search via Firestore `searchTokens` (5.1). Empty list is success.
  /// Blank / token-less [query] returns an empty list without a network call.
  /// [filter] applies optional category (5.2) and price bounds (5.3).
  Future<Result<List<Product>>> search(
    String query, {
    ProductFilter filter = ProductFilter.empty,
  });
}
