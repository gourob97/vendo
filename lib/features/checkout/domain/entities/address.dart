import 'package:freezed_annotation/freezed_annotation.dart';

part 'address.freezed.dart';

/// Saved delivery address — never a Firestore document.
@freezed
sealed class Address with _$Address {
  const Address._();

  const factory Address({
    required String id,
    @Default(AddressLabels.home) String label,
    @Default('') String recipientName,
    @Default('') String phone,
    @Default('') String line1,
    String? line2,
    @Default('') String city,
    @Default('') String state,
    @Default('') String postalCode,
    @Default(AddressDefaults.country) String country,
    @Default(false) bool isDefault,
  }) = _Address;

  /// Street lines for cards, e.g. "House 12, Road 5" or with apt.
  String get streetLine {
    final extra = line2?.trim();
    if (extra == null || extra.isEmpty) return line1.trim();
    return '${line1.trim()}, $extra';
  }

  /// City, district, postal — e.g. "Dhaka, Dhaka, 1205".
  String get localityLine {
    return [
      city.trim(),
      state.trim(),
      postalCode.trim(),
    ].where((part) => part.isNotEmpty).join(', ');
  }
}

/// Chip values on the address form (UI_SPECS 7.2).
abstract final class AddressLabels {
  static const String home = 'Home';
  static const String work = 'Work';
  static const String other = 'Other';

  static const List<String> all = [home, work, other];
}

/// Form defaults — Vendo ships for Bangladesh (Phase 4).
abstract final class AddressDefaults {
  static const String country = 'Bangladesh';
}
