import 'package:freezed_annotation/freezed_annotation.dart';

part 'checkout_config.freezed.dart';

/// Global checkout fees from `config/checkout` — never a Firestore document.
@freezed
sealed class CheckoutConfig with _$CheckoutConfig {
  const factory CheckoutConfig({
    required int shippingCents,
    required int taxBps,
    @Default(false) bool taxAppliesToShipping,
  }) = _CheckoutConfig;
}
