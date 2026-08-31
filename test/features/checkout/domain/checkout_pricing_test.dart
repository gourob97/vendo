import 'package:flutter_test/flutter_test.dart';
import 'package:vendo/features/checkout/domain/checkout_pricing.dart';
import 'package:vendo/features/checkout/domain/entities/checkout_config.dart';

void main() {
  const config = CheckoutConfig(shippingCents: 500, taxBps: 500);

  test('5% tax on subtotal only', () {
    expect(
      CheckoutPricing.taxCents(subtotalCents: 10000, config: config),
      500,
    );
    expect(
      CheckoutPricing.totalCents(subtotalCents: 10000, config: config),
      11000,
    );
  });

  test('tax on shipping when flag is set', () {
    const withShippingTax = CheckoutConfig(
      shippingCents: 500,
      taxBps: 500,
      taxAppliesToShipping: true,
    );

    expect(
      CheckoutPricing.taxCents(subtotalCents: 10000, config: withShippingTax),
      525,
    );
  });

  test('zero tax when subtotal or rate is zero', () {
    expect(
      CheckoutPricing.taxCents(subtotalCents: 0, config: config),
      0,
    );
    expect(
      CheckoutPricing.taxCents(
        subtotalCents: 10000,
        config: const CheckoutConfig(shippingCents: 500, taxBps: 0),
      ),
      0,
    );
  });

  test('rounds half away from zero', () {
    expect(
      CheckoutPricing.taxCents(subtotalCents: 1999, config: config),
      100,
    );
  });
}
