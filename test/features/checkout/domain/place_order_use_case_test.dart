import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/cart/domain/entities/cart.dart';
import 'package:vendo/features/checkout/domain/entities/address.dart';
import 'package:vendo/features/checkout/domain/entities/checkout_config.dart';
import 'package:vendo/features/checkout/domain/usecases/place_order_use_case.dart';
import 'package:vendo/features/orders/domain/entities/order.dart';

import '../../../helpers/mocks.dart';

void main() {
  const address = Address(
    id: 'a1',
    recipientName: 'Ada',
    phone: '017',
    line1: 'House 12',
    city: 'Dhaka',
    state: 'Dhaka',
    postalCode: '1205',
  );
  const config = CheckoutConfig(shippingCents: 500, taxBps: 500);
  const headphones = CartItem(
    id: 'p1__v1',
    productId: 'p1',
    variantId: 'v1',
    name: 'Headphones',
    unitPriceCents: 10000,
    quantity: 1,
  );
  const cart = Cart(items: [headphones]);
  final placed = Order(
    id: 'oid',
    orderNumber: 'ORD-20260901-OID1',
    userId: 'u1',
    items: const [
      OrderLine(
        productId: 'p1',
        variantId: 'v1',
        name: 'Headphones',
        unitPriceCents: 10000,
        quantity: 1,
      ),
    ],
    address: const OrderAddress(
      recipientName: 'Ada',
      line1: 'House 12',
      city: 'Dhaka',
    ),
    subtotalCents: 10000,
    shippingCents: 500,
    taxCents: 500,
    totalCents: 11000,
    paymentId: 'pay_1',
  );

  late MockCartRepository cartRepo;
  late MockPaymentRepository paymentRepo;
  late MockOrderRepository orderRepo;
  late PlaceOrderUseCase useCase;

  setUp(() {
    cartRepo = MockCartRepository();
    paymentRepo = MockPaymentRepository();
    orderRepo = MockOrderRepository();
    useCase = PlaceOrderUseCase(
      cartRepository: cartRepo,
      paymentRepository: paymentRepo,
      orderRepository: orderRepo,
    );
  });

  setUpAll(() {
    registerFallbackValue(placed);
  });

  test('pays, creates order, then clears cart', () async {
    when(() => cartRepo.getCart()).thenAnswer((_) async => const Result.success(cart));
    when(
      () => paymentRepo.process(amountCents: 11000),
    ).thenAnswer((_) async => const Result.success('pay_1'));
    when(() => orderRepo.create(any())).thenAnswer((_) async => Result.success(placed));
    when(() => cartRepo.clearCart()).thenAnswer((_) async => const Result.success(Unit()));

    final result = await useCase.execute(address: address, config: config);

    expect(result, Result<Order>.success(placed));
    verify(() => paymentRepo.process(amountCents: 11000)).called(1);
    verify(() => orderRepo.create(any())).called(1);
    verify(() => cartRepo.clearCart()).called(1);
  });

  test('empty cart does not pay', () async {
    when(
      () => cartRepo.getCart(),
    ).thenAnswer((_) async => const Result.success(Cart()));

    final result = await useCase.execute(address: address, config: config);

    expect(
      result,
      const Result<Order>.failure(Failure.unknown('Your cart is empty')),
    );
    verifyNever(() => paymentRepo.process(amountCents: any(named: 'amountCents')));
    verifyNever(() => orderRepo.create(any()));
    verifyNever(() => cartRepo.clearCart());
  });

  test('payment failure does not create an order', () async {
    when(() => cartRepo.getCart()).thenAnswer((_) async => const Result.success(cart));
    when(
      () => paymentRepo.process(amountCents: 11000),
    ).thenAnswer((_) async => const Result.failure(Failure.payment()));

    final result = await useCase.execute(address: address, config: config);

    expect(result, const Result<Order>.failure(Failure.payment()));
    verifyNever(() => orderRepo.create(any()));
    verifyNever(() => cartRepo.clearCart());
  });

  test('order write failure does not clear cart', () async {
    when(() => cartRepo.getCart()).thenAnswer((_) async => const Result.success(cart));
    when(
      () => paymentRepo.process(amountCents: 11000),
    ).thenAnswer((_) async => const Result.success('pay_1'));
    when(() => orderRepo.create(any())).thenAnswer(
      (_) async => const Result.failure(Failure.server()),
    );

    final result = await useCase.execute(address: address, config: config);

    expect(result, const Result<Order>.failure(Failure.server()));
    verifyNever(() => cartRepo.clearCart());
  });

  test('clearCart failure still returns the created order', () async {
    when(() => cartRepo.getCart()).thenAnswer((_) async => const Result.success(cart));
    when(
      () => paymentRepo.process(amountCents: 11000),
    ).thenAnswer((_) async => const Result.success('pay_1'));
    when(() => orderRepo.create(any())).thenAnswer((_) async => Result.success(placed));
    when(
      () => cartRepo.clearCart(),
    ).thenAnswer((_) async => const Result.failure(Failure.server()));

    final result = await useCase.execute(address: address, config: config);

    expect(result, Result<Order>.success(placed));
  });
}
