import '../../domain/entities/checkout_config.dart';
import '../models/checkout_config_dto.dart';

abstract final class CheckoutConfigMapper {
  static CheckoutConfig toEntity(CheckoutConfigDto dto) {
    return CheckoutConfig(
      shippingCents: dto.shippingCents,
      taxBps: dto.taxBps,
      taxAppliesToShipping: dto.taxAppliesToShipping,
    );
  }
}
