import '../../../../core/error/failures.dart';
import '../../../../core/error/result.dart';
import '../../../cart/domain/entities/cart.dart';
import '../../../cart/domain/repositories/cart_repository.dart';
import '../../../orders/domain/entities/order.dart';
import '../../../orders/domain/repositories/order_repository.dart';
import '../checkout_pricing.dart';
import '../entities/address.dart';
import '../entities/checkout_config.dart';
import '../repositories/payment_repository.dart';

/// Pay → create order → clear cart. Cart stays if pay or create fails.
class PlaceOrderUseCase {
  PlaceOrderUseCase({
    required this.cartRepository,
    required this.paymentRepository,
    required this.orderRepository,
  });

  final CartRepository cartRepository;
  final PaymentRepository paymentRepository;
  final OrderRepository orderRepository;

  Future<Result<Order>> execute({
    required Address address,
    required CheckoutConfig config,
  }) async {
    final cartResult = await cartRepository.getCart();
    if (cartResult is ResultFailure<Cart>) {
      return Result.failure(cartResult.failure);
    }
    final cart = (cartResult as Success<Cart>).data;
    if (cart.items.isEmpty) {
      return const Result.failure(Failure.unknown('Your cart is empty'));
    }

    final subtotal = cart.subtotalCents;
    final tax = CheckoutPricing.taxCents(
      subtotalCents: subtotal,
      config: config,
    );
    final total = CheckoutPricing.totalCents(
      subtotalCents: subtotal,
      config: config,
    );

    final payResult = await paymentRepository.process(amountCents: total);
    if (payResult is ResultFailure<String>) {
      return Result.failure(payResult.failure);
    }
    final paymentId = (payResult as Success<String>).data;

    final created = await orderRepository.create(
      Order(
        id: '',
        orderNumber: '',
        userId: '',
        items: [for (final item in cart.items) _toLine(item)],
        address: _toAddress(address),
        subtotalCents: subtotal,
        shippingCents: config.shippingCents,
        taxCents: tax,
        totalCents: total,
        paymentId: paymentId,
      ),
    );
    if (created is ResultFailure<Order>) {
      return created;
    }

    await cartRepository.clearCart();
    return created;
  }

  static OrderLine _toLine(CartItem item) {
    return OrderLine(
      productId: item.productId,
      variantId: item.variantId,
      name: item.name,
      imageUrl: item.imageUrl,
      color: item.color,
      size: item.size,
      unitPriceCents: item.unitPriceCents,
      quantity: item.quantity,
    );
  }

  static OrderAddress _toAddress(Address address) {
    return OrderAddress(
      label: address.label,
      recipientName: address.recipientName,
      phone: address.phone,
      line1: address.line1,
      line2: address.line2,
      city: address.city,
      state: address.state,
      postalCode: address.postalCode,
      country: address.country,
    );
  }
}
