import '../../domain/entities/address.dart';
import '../models/address_dto.dart';

abstract final class AddressMapper {
  static Address toEntity(AddressDto dto) {
    final label = dto.label.trim();
    return Address(
      id: dto.id,
      label: label.isEmpty ? AddressLabels.home : label,
      recipientName: dto.recipientName,
      phone: dto.phone,
      line1: dto.line1,
      line2: dto.line2,
      city: dto.city,
      state: dto.state,
      postalCode: dto.postalCode,
      country: dto.country.trim().isEmpty
          ? AddressDefaults.country
          : dto.country,
      isDefault: dto.isDefault,
    );
  }

  static List<Address> toEntities(List<AddressDto> dtos) {
    return [for (final dto in dtos) toEntity(dto)]..sort(_compare);
  }

  static AddressDto toDto(Address address) {
    return AddressDto(
      id: address.id,
      label: address.label,
      recipientName: address.recipientName,
      phone: address.phone,
      line1: address.line1,
      line2: address.line2,
      city: address.city,
      state: address.state,
      postalCode: address.postalCode,
      country: address.country,
      isDefault: address.isDefault,
    );
  }

  static int _compare(Address a, Address b) {
    if (a.isDefault != b.isDefault) return a.isDefault ? -1 : 1;
    final byLabel = a.label.compareTo(b.label);
    if (byLabel != 0) return byLabel;
    return a.id.compareTo(b.id);
  }
}
