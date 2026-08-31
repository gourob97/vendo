import 'package:flutter_test/flutter_test.dart';
import 'package:vendo/features/checkout/data/mappers/checkout_config_mapper.dart';
import 'package:vendo/features/checkout/data/models/checkout_config_dto.dart';
import 'package:vendo/features/checkout/domain/entities/checkout_config.dart';

void main() {
  test('fromJson maps shipping, tax bps, and tax-on-shipping flag', () {
    final dto = CheckoutConfigDto.fromJson({
      'shippingCents': 500,
      'taxBps': 500,
      'taxAppliesToShipping': false,
    });

    expect(
      CheckoutConfigMapper.toEntity(dto),
      const CheckoutConfig(
        shippingCents: 500,
        taxBps: 500,
      ),
    );
  });

  test('fromJson treats Firestore doubles and missing flag', () {
    final dto = CheckoutConfigDto.fromJson({
      'shippingCents': 500.0,
      'taxBps': '500',
    });

    expect(dto.shippingCents, 500);
    expect(dto.taxBps, 500);
    expect(dto.taxAppliesToShipping, isFalse);
  });

  test('fromJson clamps negative values to zero', () {
    final dto = CheckoutConfigDto.fromJson({
      'shippingCents': -1,
      'taxBps': -15,
    });

    expect(dto.shippingCents, 0);
    expect(dto.taxBps, 0);
  });
}
