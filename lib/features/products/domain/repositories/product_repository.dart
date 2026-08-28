import '../../../../core/error/result.dart';
import '../entities/product.dart';

/// Catalog reads. Writes stay server-side / console (Firestore rules deny client writes).
abstract class ProductRepository {
  /// Featured products for Home (2.1). Empty list is success, not an error.
  Future<Result<List<Product>>> getFeatured();
}
