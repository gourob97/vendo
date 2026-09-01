import '../../../../core/error/result.dart';
import '../entities/cart.dart';

/// Cart CRUD + live watch. Writes go to `carts/{uid}`.
abstract class CartRepository {
  /// Emits the current cart on subscribe, then on every Firestore change.
  /// Missing doc / signed out is an empty [Cart], not an error.
  Stream<Result<Cart>> watchCart();

  /// Merge [item.quantity] into the existing line when product+variant match.
  Future<Result<Unit>> addItem(CartItem item);

  /// Absolute quantity. [quantity] <= 0 removes the line.
  Future<Result<Unit>> setQuantity(String lineId, int quantity);

  Future<Result<Unit>> removeItem(String lineId);

  /// One-shot read of `carts/{uid}`. Missing doc / signed out is empty.
  Future<Result<Cart>> getCart();

  /// Replaces `items` with `{}`. No-op if the cart doc is already empty.
  Future<Result<Unit>> clearCart();
}
