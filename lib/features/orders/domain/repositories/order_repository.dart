import '../../../../core/error/result.dart';
import '../entities/order.dart';
import '../entities/order_page.dart';

/// `orders/{id}` — client creates with status `placed`; status updates are denied.
abstract class OrderRepository {
  Future<Result<Order>> create(Order draft);

  Future<Result<Order>> getById(String id);

  /// Existing order for this mock payment, if any (`null` = none).
  Future<Result<Order?>> findByPaymentId(String paymentId);

  /// Current user's orders, newest first, 15 per page (8.1).
  /// Empty [OrderPage.items] is success. Pass [startAfterId] from the previous
  /// [OrderPage.nextCursor].
  Future<Result<OrderPage>> listMine({String? startAfterId});
}
