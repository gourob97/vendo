import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/exceptions.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/checkout/data/models/address_dto.dart';
import 'package:vendo/features/checkout/data/repositories/address_repository_impl.dart';
import 'package:vendo/features/checkout/domain/entities/address.dart';

import '../../../helpers/mocks.dart';

void main() {
  late MockFirestoreAddressDataSource dataSource;
  late AddressRepositoryImpl repo;

  const home = Address(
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

  setUp(() {
    dataSource = MockFirestoreAddressDataSource();
    repo = AddressRepositoryImpl(dataSource);
  });

  setUpAll(() {
    registerFallbackValue(const AddressDto(id: 'id', label: 'Home'));
  });

  test('watchAddresses maps empty list', () async {
    when(
      () => dataSource.watchAddresses(),
    ).thenAnswer((_) => Stream.value(const []));

    final result = await repo.watchAddresses().first;
    result.when(
      success: (addresses) => expect(addresses, isEmpty),
      failure: (_) => fail('expected success'),
    );
  });

  test('watchAddresses maps DTOs to entities', () async {
    when(() => dataSource.watchAddresses()).thenAnswer(
      (_) => Stream.value([
        const AddressDto(
          id: 'a1',
          label: 'Home',
          recipientName: 'Ada',
          phone: '01712345678',
          line1: 'House 12',
          city: 'Dhaka',
          state: 'Dhaka',
          postalCode: '1205',
          country: 'Bangladesh',
          isDefault: true,
        ),
      ]),
    );

    final result = await repo.watchAddresses().first;
    result.when(
      success: (addresses) => expect(addresses, [home]),
      failure: (_) => fail('expected success'),
    );
  });

  test('watchAddresses maps PermissionException', () async {
    when(
      () => dataSource.watchAddresses(),
    ).thenAnswer((_) => Stream.error(const PermissionException('denied')));

    expect(
      await repo.watchAddresses().first,
      const Result<List<Address>>.failure(Failure.permission('denied')),
    );
  });

  test('getById maps NotFoundException', () async {
    when(
      () => dataSource.getById('missing'),
    ).thenThrow(const NotFoundException('Address not found'));

    expect(
      await repo.getById('missing'),
      const Result<Address>.failure(Failure.notFound('Address not found')),
    );
  });

  test('save succeeds', () async {
    when(() => dataSource.save(any())).thenAnswer((_) async {});

    expect(await repo.save(home), const Result<Unit>.success(Unit()));
  });
}
