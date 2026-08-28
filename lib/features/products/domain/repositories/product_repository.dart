import '../../../../core/error/result.dart';
import '../entities/category.dart';
import '../entities/product.dart';

/// Catalog reads. Writes stay server-side / console (Firestore rules deny client writes).
abstract class ProductRepository {
  /// Featured products for Home (2.1). Empty list is success, not an error.
  Future<Result<List<Product>>> getFeatured();

  /// Active categories for Home shortcuts (2.2) and the Categories tab (3.1).
  /// Empty list is success, not an error. Order is [sortOrder] from Firestore.
  Future<Result<List<Category>>> getCategories();
}
