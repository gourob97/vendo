/// Firestore shape for `config/checkout`.
class CheckoutConfigDto {
  const CheckoutConfigDto({
    required this.shippingCents,
    required this.taxBps,
    this.taxAppliesToShipping = false,
  });

  final int shippingCents;
  final int taxBps;
  final bool taxAppliesToShipping;

  factory CheckoutConfigDto.fromJson(Map<String, dynamic> json) {
    return CheckoutConfigDto(
      shippingCents: _readNonNegativeInt(json['shippingCents']),
      taxBps: _readNonNegativeInt(json['taxBps']),
      taxAppliesToShipping: json['taxAppliesToShipping'] == true,
    );
  }

  static int _readNonNegativeInt(Object? value) {
    final parsed = switch (value) {
      int n => n,
      num n => n.toInt(),
      String s => int.tryParse(s) ?? 0,
      _ => 0,
    };
    return parsed < 0 ? 0 : parsed;
  }
}
