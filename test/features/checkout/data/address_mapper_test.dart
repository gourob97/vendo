import 'package:flutter_test/flutter_test.dart';
import 'package:vendo/features/checkout/data/mappers/address_mapper.dart';
import 'package:vendo/features/checkout/data/models/address_dto.dart';
import 'package:vendo/features/checkout/domain/entities/address.dart';

void main() {
  test('fromJson maps fields and defaults empty country to Bangladesh', () {
    final dto = AddressDto.fromJson('a1', {
      'label': 'Home',
      'recipientName': 'Ada',
      'phone': '01712345678',
      'line1': 'House 12, Road 5',
      'line2': 'Banani',
      'city': 'Dhaka',
      'state': 'Dhaka',
      'postalCode': '1205',
      'isDefault': true,
    });

    expect(
      AddressMapper.toEntity(dto),
      const Address(
        id: 'a1',
        label: 'Home',
        recipientName: 'Ada',
        phone: '01712345678',
        line1: 'House 12, Road 5',
        line2: 'Banani',
        city: 'Dhaka',
        state: 'Dhaka',
        postalCode: '1205',
        country: 'Bangladesh',
        isDefault: true,
      ),
    );
  });

  test('toEntities sorts default first then by label', () {
    final entities = AddressMapper.toEntities([
      const AddressDto(id: 'w', label: 'Work', city: 'Chittagong'),
      const AddressDto(id: 'h', label: 'Home', isDefault: true, city: 'Dhaka'),
    ]);

    expect(entities.map((a) => a.id), ['h', 'w']);
  });

  test('toDto round-trips entity fields', () {
    const address = Address(
      id: 'a1',
      label: 'Home',
      recipientName: 'Ada',
      phone: '01712345678',
      line1: 'House 12',
      city: 'Dhaka',
      state: 'Dhaka',
      postalCode: '1205',
      isDefault: true,
    );

    expect(AddressMapper.toEntity(AddressMapper.toDto(address)), address);
  });
}
