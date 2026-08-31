import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/checkout/domain/entities/address.dart';
import 'package:vendo/features/checkout/presentation/bloc/checkout_bloc.dart';

import '../../../../helpers/mocks.dart';

void main() {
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
  const work = Address(
    id: 'a2',
    label: 'Work',
    recipientName: 'Ada',
    phone: '01812345678',
    line1: 'Gulshan',
    city: 'Dhaka',
    state: 'Dhaka',
    postalCode: '1212',
  );

  late MockAddressRepository repo;
  late StreamController<Result<List<Address>>> addressStream;

  setUp(() {
    repo = MockAddressRepository();
    addressStream = StreamController<Result<List<Address>>>.broadcast();
    when(() => repo.watchAddresses()).thenAnswer((_) => addressStream.stream);
  });

  tearDown(() async {
    await addressStream.close();
  });

  CheckoutBloc buildBloc() => CheckoutBloc(addressRepository: repo);

  test('starts in loading', () {
    expect(buildBloc().state, const CheckoutState.loading());
  });

  blocTest<CheckoutBloc, CheckoutState>(
    'preselects the default address',
    build: () {
      when(
        () => repo.watchAddresses(),
      ).thenAnswer((_) => Stream.value(const Result.success([work, home])));
      return buildBloc();
    },
    act: (bloc) => bloc.add(const CheckoutEvent.started()),
    wait: const Duration(milliseconds: 20),
    expect: () => [
      const CheckoutState.loading(),
      const CheckoutState.loaded(addresses: [work, home], selectedId: 'a1'),
    ],
  );

  blocTest<CheckoutBloc, CheckoutState>(
    'empty list is loaded with no selection',
    build: () {
      when(
        () => repo.watchAddresses(),
      ).thenAnswer((_) => Stream.value(const Result.success([])));
      return buildBloc();
    },
    act: (bloc) => bloc.add(const CheckoutEvent.started()),
    wait: const Duration(milliseconds: 20),
    expect: () => [
      const CheckoutState.loading(),
      const CheckoutState.loaded(addresses: []),
    ],
  );

  blocTest<CheckoutBloc, CheckoutState>(
    'watch failure emits error',
    build: () {
      when(() => repo.watchAddresses()).thenAnswer(
        (_) => Stream.value(const Result.failure(Failure.permission('denied'))),
      );
      return buildBloc();
    },
    act: (bloc) => bloc.add(const CheckoutEvent.started()),
    wait: const Duration(milliseconds: 20),
    expect: () => [
      const CheckoutState.loading(),
      const CheckoutState.error(Failure.permission('denied')),
    ],
  );

  test('continue without a selection sets actionFailure', () async {
    when(() => repo.watchAddresses()).thenAnswer((_) async* {
      yield const Result.success(<Address>[]);
      yield* addressStream.stream;
    });

    final bloc = buildBloc()..add(const CheckoutEvent.started());
    await Future<void>.delayed(const Duration(milliseconds: 20));
    bloc.add(const CheckoutEvent.continueRequested());
    await Future<void>.delayed(const Duration(milliseconds: 20));

    expect(
      bloc.state,
      const CheckoutState.loaded(
        addresses: [],
        actionFailure: Failure.unknown('Select an address'),
      ),
    );
    await bloc.close();
  });

  test('continue with a selection moves to review', () async {
    when(() => repo.watchAddresses()).thenAnswer((_) async* {
      yield const Result.success([home]);
      yield* addressStream.stream;
    });

    final bloc = buildBloc()..add(const CheckoutEvent.started());
    await Future<void>.delayed(const Duration(milliseconds: 20));
    bloc.add(const CheckoutEvent.continueRequested());
    await Future<void>.delayed(const Duration(milliseconds: 20));

    expect(
      bloc.state,
      const CheckoutState.loaded(
        addresses: [home],
        selectedId: 'a1',
        step: CheckoutStep.review,
      ),
    );
    await bloc.close();
  });
}
