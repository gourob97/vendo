import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/checkout/domain/entities/address.dart';
import 'package:vendo/features/checkout/domain/entities/checkout_config.dart';
import 'package:vendo/features/checkout/domain/usecases/place_order_outcome.dart';
import 'package:vendo/features/checkout/presentation/bloc/checkout_bloc.dart';
import 'package:vendo/features/orders/domain/entities/order.dart';

import '../../../../helpers/fake_connectivity_observer.dart';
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
  const config = CheckoutConfig(shippingCents: 500, taxBps: 500);

  late MockAddressRepository repo;
  late MockCheckoutConfigRepository configRepo;
  late MockPlaceOrderUseCase placeOrder;
  late StreamController<Result<List<Address>>> addressStream;
  late StreamController<Result<CheckoutConfig>> configStream;

  setUpAll(() {
    registerFallbackValue(home);
    registerFallbackValue(config);
  });

  setUp(() {
    repo = MockAddressRepository();
    configRepo = MockCheckoutConfigRepository();
    placeOrder = MockPlaceOrderUseCase();
    addressStream = StreamController<Result<List<Address>>>.broadcast();
    configStream = StreamController<Result<CheckoutConfig>>.broadcast();
    when(() => repo.watchAddresses()).thenAnswer((_) => addressStream.stream);
    when(() => configRepo.watchConfig()).thenAnswer((_) => configStream.stream);
  });

  tearDown(() async {
    await addressStream.close();
    await configStream.close();
  });

  CheckoutBloc buildBloc() => CheckoutBloc(
    addressRepository: repo,
    checkoutConfigRepository: configRepo,
    placeOrderUseCase: placeOrder,
  );

  void stubLoaded({
    List<Address> addresses = const [home],
    CheckoutConfig checkoutConfig = config,
  }) {
    when(() => repo.watchAddresses()).thenAnswer(
      (_) => Stream.value(Result.success(addresses)),
    );
    when(() => configRepo.watchConfig()).thenAnswer(
      (_) => Stream.value(Result.success(checkoutConfig)),
    );
  }

  test('starts in loading', () {
    expect(buildBloc().state, const CheckoutState.loading());
  });

  blocTest<CheckoutBloc, CheckoutState>(
    'preselects the default address once config arrives',
    build: () {
      when(() => repo.watchAddresses()).thenAnswer(
        (_) => Stream.value(const Result.success([work, home])),
      );
      when(
        () => configRepo.watchConfig(),
      ).thenAnswer((_) => Stream.value(const Result.success(config)));
      return buildBloc();
    },
    act: (bloc) => bloc.add(const CheckoutEvent.started()),
    wait: const Duration(milliseconds: 20),
    expect: () => [
      const CheckoutState.loading(),
      const CheckoutState.loaded(
        addresses: [work, home],
        config: config,
        selectedId: 'a1',
      ),
    ],
  );

  blocTest<CheckoutBloc, CheckoutState>(
    'empty list is loaded with no selection',
    build: () {
      stubLoaded(addresses: const []);
      return buildBloc();
    },
    act: (bloc) => bloc.add(const CheckoutEvent.started()),
    wait: const Duration(milliseconds: 20),
    expect: () => [
      const CheckoutState.loading(),
      const CheckoutState.loaded(addresses: [], config: config),
    ],
  );

  blocTest<CheckoutBloc, CheckoutState>(
    'watch failure emits error',
    build: () {
      when(() => repo.watchAddresses()).thenAnswer(
        (_) => Stream.value(const Result.failure(Failure.permission('denied'))),
      );
      when(
        () => configRepo.watchConfig(),
      ).thenAnswer((_) => Stream.value(const Result.success(config)));
      return buildBloc();
    },
    act: (bloc) => bloc.add(const CheckoutEvent.started()),
    wait: const Duration(milliseconds: 20),
    expect: () => [
      const CheckoutState.loading(),
      const CheckoutState.error(Failure.permission('denied')),
    ],
  );

  blocTest<CheckoutBloc, CheckoutState>(
    'missing config emits error',
    build: () {
      when(() => repo.watchAddresses()).thenAnswer(
        (_) => Stream.value(const Result.success([home])),
      );
      when(() => configRepo.watchConfig()).thenAnswer(
        (_) => Stream.value(
          const Result.failure(Failure.notFound('Checkout config not found')),
        ),
      );
      return buildBloc();
    },
    act: (bloc) => bloc.add(const CheckoutEvent.started()),
    wait: const Duration(milliseconds: 20),
    expect: () => [
      const CheckoutState.loading(),
      const CheckoutState.error(
        Failure.notFound('Checkout config not found'),
      ),
    ],
  );

  test('continue without a selection sets actionFailure', () async {
    when(() => repo.watchAddresses()).thenAnswer((_) async* {
      yield const Result.success(<Address>[]);
      yield* addressStream.stream;
    });
    when(() => configRepo.watchConfig()).thenAnswer((_) async* {
      yield const Result.success(config);
      yield* configStream.stream;
    });

    final bloc = buildBloc()..add(const CheckoutEvent.started());
    await Future<void>.delayed(const Duration(milliseconds: 20));
    bloc.add(const CheckoutEvent.continueRequested());
    await Future<void>.delayed(const Duration(milliseconds: 20));

    expect(
      bloc.state,
      const CheckoutState.loaded(
        addresses: [],
        config: config,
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
    when(() => configRepo.watchConfig()).thenAnswer((_) async* {
      yield const Result.success(config);
      yield* configStream.stream;
    });

    final bloc = buildBloc()..add(const CheckoutEvent.started());
    await Future<void>.delayed(const Duration(milliseconds: 20));
    bloc.add(const CheckoutEvent.continueRequested());
    await Future<void>.delayed(const Duration(milliseconds: 20));

    expect(
      bloc.state,
      const CheckoutState.loaded(
        addresses: [home],
        config: config,
        selectedId: 'a1',
        step: CheckoutStep.review,
      ),
    );
    await bloc.close();
  });

  test('continue from review moves to payment', () async {
    when(() => repo.watchAddresses()).thenAnswer((_) async* {
      yield const Result.success([home]);
      yield* addressStream.stream;
    });
    when(() => configRepo.watchConfig()).thenAnswer((_) async* {
      yield const Result.success(config);
      yield* configStream.stream;
    });

    final bloc = buildBloc()..add(const CheckoutEvent.started());
    await Future<void>.delayed(const Duration(milliseconds: 20));
    bloc.add(const CheckoutEvent.continueRequested());
    await Future<void>.delayed(const Duration(milliseconds: 20));
    bloc.add(const CheckoutEvent.continueRequested());
    await Future<void>.delayed(const Duration(milliseconds: 20));

    expect(
      bloc.state,
      const CheckoutState.loaded(
        addresses: [home],
        config: config,
        selectedId: 'a1',
        step: CheckoutStep.payment,
      ),
    );
    await bloc.close();
  });

  Future<CheckoutBloc> toPayment() async {
    when(() => repo.watchAddresses()).thenAnswer((_) async* {
      yield const Result.success([home]);
      yield* addressStream.stream;
    });
    when(() => configRepo.watchConfig()).thenAnswer((_) async* {
      yield const Result.success(config);
      yield* configStream.stream;
    });
    final bloc = buildBloc()..add(const CheckoutEvent.started());
    await Future<void>.delayed(const Duration(milliseconds: 20));
    bloc.add(const CheckoutEvent.continueRequested());
    await Future<void>.delayed(const Duration(milliseconds: 20));
    bloc.add(const CheckoutEvent.continueRequested());
    await Future<void>.delayed(const Duration(milliseconds: 20));
    return bloc;
  }

  test('payRequested sets placedOrderId on success', () async {
    const placed = Order(
      id: 'oid',
      orderNumber: 'ORD-1',
      userId: 'u1',
      address: OrderAddress(recipientName: 'Ada', line1: 'House 12'),
      subtotalCents: 10000,
      shippingCents: 500,
      taxCents: 500,
      totalCents: 11000,
      paymentId: 'pay_1',
    );
    when(
      () => placeOrder.execute(
        address: any(named: 'address'),
        config: any(named: 'config'),
        paymentId: any(named: 'paymentId'),
      ),
    ).thenAnswer((_) async => PlaceOrderSuccess(placed));

    final bloc = await toPayment();
    bloc.add(const CheckoutEvent.payRequested());
    await Future<void>.delayed(const Duration(milliseconds: 40));

    expect(
      bloc.state,
      const CheckoutState.loaded(
        addresses: [home],
        config: config,
        selectedId: 'a1',
        step: CheckoutStep.payment,
        isPlacingOrder: true,
        placedOrderId: 'oid',
      ),
    );
    await bloc.close();
  });

  test('payRequested sets paymentFailure on use case failure', () async {
    when(
      () => placeOrder.execute(
        address: any(named: 'address'),
        config: any(named: 'config'),
        paymentId: any(named: 'paymentId'),
      ),
    ).thenAnswer((_) async => const PlaceOrderFailure(Failure.payment()));

    final bloc = await toPayment();
    bloc.add(const CheckoutEvent.payRequested());
    await Future<void>.delayed(const Duration(milliseconds: 40));

    expect(
      bloc.state,
      const CheckoutState.loaded(
        addresses: [home],
        config: config,
        selectedId: 'a1',
        step: CheckoutStep.payment,
        paymentFailure: Failure.payment(),
      ),
    );
    await bloc.close();
  });

  test('second payRequested after success does not call the use case', () async {
    const placed = Order(
      id: 'oid',
      orderNumber: 'ORD-1',
      userId: 'u1',
      address: OrderAddress(recipientName: 'Ada', line1: 'House 12'),
      subtotalCents: 10000,
      shippingCents: 500,
      taxCents: 500,
      totalCents: 11000,
      paymentId: 'pay_1',
    );
    when(
      () => placeOrder.execute(
        address: any(named: 'address'),
        config: any(named: 'config'),
        paymentId: any(named: 'paymentId'),
      ),
    ).thenAnswer((_) async => const PlaceOrderSuccess(placed));

    final bloc = await toPayment();
    bloc.add(const CheckoutEvent.payRequested());
    await Future<void>.delayed(const Duration(milliseconds: 40));
    bloc.add(const CheckoutEvent.payRequested());
    await Future<void>.delayed(const Duration(milliseconds: 40));

    verify(
      () => placeOrder.execute(
        address: any(named: 'address'),
        config: any(named: 'config'),
        paymentId: any(named: 'paymentId'),
      ),
    ).called(1);
    await bloc.close();
  });

  test('offline payRequested does not call the use case', () async {
    when(() => repo.watchAddresses()).thenAnswer(
      (_) => Stream.value(const Result.success([home])),
    );
    when(
      () => configRepo.watchConfig(),
    ).thenAnswer((_) => Stream.value(const Result.success(config)));

    final bloc = CheckoutBloc(
      addressRepository: repo,
      checkoutConfigRepository: configRepo,
      placeOrderUseCase: placeOrder,
      connectivityObserver: FakeConnectivityObserver(Stream.value(false)),
    )..add(const CheckoutEvent.started());
    await Future<void>.delayed(const Duration(milliseconds: 20));
    bloc.add(const CheckoutEvent.continueRequested());
    await Future<void>.delayed(const Duration(milliseconds: 20));
    bloc.add(const CheckoutEvent.continueRequested());
    await Future<void>.delayed(const Duration(milliseconds: 20));
    bloc.add(const CheckoutEvent.payRequested());
    await Future<void>.delayed(const Duration(milliseconds: 20));

    verifyNever(
      () => placeOrder.execute(
        address: any(named: 'address'),
        config: any(named: 'config'),
        paymentId: any(named: 'paymentId'),
      ),
    );
    expect(
      bloc.state,
      const CheckoutState.loaded(
        addresses: [home],
        config: config,
        selectedId: 'a1',
        step: CheckoutStep.payment,
        isOnline: false,
        paymentFailure: Failure.network(
          "You're offline. Connect to complete your order.",
        ),
      ),
    );
    await bloc.close();
  });

  test('retry passes stored paymentId after a charged failure', () async {
    when(
      () => placeOrder.execute(
        address: any(named: 'address'),
        config: any(named: 'config'),
        paymentId: any(named: 'paymentId'),
      ),
    ).thenAnswer(
      (_) async => const PlaceOrderFailure(Failure.server(), paymentId: 'pay_1'),
    );

    final bloc = await toPayment();
    bloc.add(const CheckoutEvent.payRequested());
    await Future<void>.delayed(const Duration(milliseconds: 40));
    bloc.add(const CheckoutEvent.payFailureCleared());
    await Future<void>.delayed(const Duration(milliseconds: 20));
    bloc.add(const CheckoutEvent.payRequested());
    await Future<void>.delayed(const Duration(milliseconds: 40));

    final captured = verify(
      () => placeOrder.execute(
        address: any(named: 'address'),
        config: any(named: 'config'),
        paymentId: captureAny(named: 'paymentId'),
      ),
    ).captured;
    expect(captured, [null, 'pay_1']);
    await bloc.close();
  });
}
