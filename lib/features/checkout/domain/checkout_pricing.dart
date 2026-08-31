import 'entities/checkout_config.dart';

/// Review / order totals from cart subtotal + [CheckoutConfig].
///
/// Tax is `round(taxable * taxBps / 10000)`. Shipping is not taxed unless
/// [CheckoutConfig.taxAppliesToShipping] is true.
abstract final class CheckoutPricing {
  static int taxCents({
    required int subtotalCents,
    required CheckoutConfig config,
  }) {
    final taxable = config.taxAppliesToShipping
        ? subtotalCents + config.shippingCents
        : subtotalCents;
    if (taxable <= 0 || config.taxBps <= 0) return 0;
    return (taxable * config.taxBps / 10000).round();
  }

  static int totalCents({
    required int subtotalCents,
    required CheckoutConfig config,
  }) {
    return subtotalCents +
        config.shippingCents +
        taxCents(subtotalCents: subtotalCents, config: config);
  }
}
