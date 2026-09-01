import '../../../../core/error/result.dart';
import '../entities/order.dart';

/// `orders/{id}` — client creates with status `placed`; status updates are denied.
abstract class OrderRepository {
  Future<Result<Order>> create(Order draft);

  Future<Result<Order>> getById(String id);
}
