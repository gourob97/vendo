import '../../../../core/error/failures.dart';
import '../../../../core/error/result.dart';
import '../../../cart/domain/entities/cart.dart';
import '../../../cart/domain/repositories/cart_repository.dart';
import '../../../orders/domain/entities/order.dart';
import '../../../orders/domain/repositories/order_repository.dart';
import '../../../products/domain/entities/product_detail.dart';
import '../../../products/domain/repositories/product_repository.dart';
import '../checkout_pricing.dart';
import '../entities/address.dart';
import '../entities/checkout_config.dart';
import '../repositories/payment_repository.dart';
import 'place_order_outcome.dart';

/// Pay → create order (idempotent on [paymentId]) → clear cart.
///
/// Cart stays if pay or create fails. A reusable [paymentId] is returned on
/// those failures so retry does not mock-charge twice.
class PlaceOrderUseCase {
  PlaceOrderUseCase({
    required this.cartRepository,
    required this.paymentRepository,
    required this.orderRepository,
    required this.productRepository,
    this.clearCartAttempts = 3,
  });

  final CartRepository cartRepository;
  final PaymentRepository paymentRepository;
  final OrderRepository orderRepository;
  final ProductRepository productRepository;
  final int clearCartAttempts;

  Future<PlaceOrderOutcome> execute({
    required Address address,
    required CheckoutConfig config,
    String? paymentId,
  }) async {
    final cartResult = await cartRepository.getCart();
    if (cartResult is ResultFailure<Cart>) {
      return PlaceOrderFailure(cartResult.failure);
    }
    final cart = (cartResult as Success<Cart>).data;
    if (cart.items.isEmpty) {
      return const PlaceOrderFailure(Failure.unknown('Your cart is empty'));
    }

    final stockFailure = await _validateCatalog(cart);
    if (stockFailure != null) return PlaceOrderFailure(stockFailure);

    final subtotal = cart.subtotalCents;
    final tax = CheckoutPricing.taxCents(
      subtotalCents: subtotal,
      config: config,
    );
    final total = CheckoutPricing.totalCents(
      subtotalCents: subtotal,
      config: config,
    );

    var chargedPaymentId = paymentId?.trim() ?? '';
    if (chargedPaymentId.isEmpty) {
      final payResult = await paymentRepository.process(amountCents: total);
      if (payResult is ResultFailure<String>) {
        return PlaceOrderFailure(payResult.failure);
      }
      chargedPaymentId = (payResult as Success<String>).data;
    }

    final existing = await orderRepository.findByPaymentId(chargedPaymentId);
    if (existing is ResultFailure<Order?>) {
      return PlaceOrderFailure(existing.failure, paymentId: chargedPaymentId);
    }
    var order = (existing as Success<Order?>).data;

    if (order == null) {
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
          paymentId: chargedPaymentId,
        ),
      );
      if (created is ResultFailure<Order>) {
        return PlaceOrderFailure(created.failure, paymentId: chargedPaymentId);
      }
      order = (created as Success<Order>).data;
    }

    final clearFailure = await _clearCart();
    if (clearFailure != null) {
      return PlaceOrderFailure(clearFailure, paymentId: chargedPaymentId);
    }
    return PlaceOrderSuccess(order);
  }

  Future<Failure?> _clearCart() async {
    Failure? last;
    final attempts = clearCartAttempts < 1 ? 1 : clearCartAttempts;
    for (var i = 0; i < attempts; i++) {
      final result = await cartRepository.clearCart();
      if (result is Success<Unit>) return null;
      last = (result as ResultFailure<Unit>).failure;
    }
    return last ?? const Failure.unknown('Could not empty your cart');
  }

  Future<Failure?> _validateCatalog(Cart cart) async {
    final cache = <String, ProductDetail>{};
    for (final item in cart.items) {
      var product = cache[item.productId];
      if (product == null) {
        final result = await productRepository.getById(item.productId);
        if (result is ResultFailure<ProductDetail>) {
          return result.failure;
        }
        product = (result as Success<ProductDetail>).data;
        cache[item.productId] = product;
      }

      ProductVariant? variant;
      for (final candidate in product.variants) {
        if (candidate.id == item.variantId) {
          variant = candidate;
          break;
        }
      }
      if (variant == null) {
        return Failure.notFound('${item.name} is no longer available');
      }
      if (item.quantity > variant.stockQty) {
        return Failure.stock(
          variant.stockQty <= 0
              ? '${item.name} is out of stock'
              : 'Only ${variant.stockQty} of ${item.name} available',
        );
      }
      if (product.priceFor(variant) != item.unitPriceCents) {
        return const Failure.unknown(
          'Prices changed. Review your cart and try again.',
        );
      }
    }
    return null;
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
