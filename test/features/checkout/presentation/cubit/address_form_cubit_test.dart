import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/checkout/domain/entities/address.dart';
import 'package:vendo/features/checkout/presentation/cubit/address_form_cubit.dart';

import '../../../../helpers/mocks.dart';

void main() {
  late MockAddressRepository repo;
  late AddressFormCubit cubit;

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

  setUpAll(() {
    registerFallbackValue(home);
  });

  setUp(() {
    repo = MockAddressRepository();
  });

  tearDown(() => cubit.close());

  test('add form defaults country to Bangladesh', () async {
    cubit = AddressFormCubit(
      addressRepository: repo,
      initialRecipientName: 'Ada',
    );
    await cubit.load();

    final state = cubit.state;
    expect(state, isA<AddressFormEditing>());
    state as AddressFormEditing;
    expect(state.draft.country, AddressDefaults.country);
    expect(state.draft.recipientName, 'Ada');
    expect(state.draft.isDefault, isTrue);
  });

  test('invalid phone does not call repo', () async {
    cubit = AddressFormCubit(addressRepository: repo);
    await cubit.load();

    await cubit.save(
      label: 'Home',
      recipientName: 'Ada',
      phone: '123',
      line1: 'House 12',
      city: 'Dhaka',
      state: 'Dhaka',
      postalCode: '1205',
      country: 'Bangladesh',
      isDefault: true,
    );

    final state = cubit.state;
    expect(state, isA<AddressFormEditing>());
    state as AddressFormEditing;
    expect(state.fieldErrors['phone'], 'Enter a valid phone number');
    verifyNever(() => repo.save(any()));
  });

  test('valid save emits saved', () async {
    cubit = AddressFormCubit(addressRepository: repo);
    await cubit.load();
    when(
      () => repo.save(any()),
    ).thenAnswer((_) async => const Result.success(Unit()));

    await cubit.save(
      label: 'Home',
      recipientName: 'Ada',
      phone: '01712345678',
      line1: 'House 12',
      city: 'Dhaka',
      state: 'Dhaka',
      postalCode: '1205',
      country: 'Bangladesh',
      isDefault: true,
    );

    expect(cubit.state, const AddressFormState.saved());
    verify(() => repo.save(any())).called(1);
  });
}
