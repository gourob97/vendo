import '../../../../core/error/failures.dart';
import '../../../orders/domain/entities/order.dart';

/// Result of [PlaceOrderUseCase]. [paymentId] is set after mock pay succeeds
/// so a retry can skip charging again.
sealed class PlaceOrderOutcome {
  const PlaceOrderOutcome();
}

final class PlaceOrderSuccess extends PlaceOrderOutcome {
  const PlaceOrderSuccess(this.order);

  final Order order;
}

final class PlaceOrderFailure extends PlaceOrderOutcome {
  const PlaceOrderFailure(this.failure, {this.paymentId});

  final Failure failure;
  final String? paymentId;
}
