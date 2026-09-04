import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/cart/domain/entities/cart.dart';
import 'package:vendo/features/checkout/domain/entities/address.dart';
import 'package:vendo/features/checkout/domain/entities/checkout_config.dart';
import 'package:vendo/features/checkout/domain/usecases/place_order_outcome.dart';
import 'package:vendo/features/checkout/domain/usecases/place_order_use_case.dart';
import 'package:vendo/features/orders/domain/entities/order.dart';
import 'package:vendo/features/products/domain/entities/product_detail.dart';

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
  const catalog = ProductDetail(
    id: 'p1',
    name: 'Headphones',
    priceCents: 10000,
    imageUrls: [''],
    variants: [ProductVariant(id: 'v1', stockQty: 5, priceCents: 10000)],
  );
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
  late MockProductRepository productRepo;
  late PlaceOrderUseCase useCase;

  setUp(() {
    cartRepo = MockCartRepository();
    paymentRepo = MockPaymentRepository();
    orderRepo = MockOrderRepository();
    productRepo = MockProductRepository();
    useCase = PlaceOrderUseCase(
      cartRepository: cartRepo,
      paymentRepository: paymentRepo,
      orderRepository: orderRepo,
      productRepository: productRepo,
    );
    when(
      () => productRepo.getById('p1'),
    ).thenAnswer((_) async => const Result.success(catalog));
    when(
      () => orderRepo.findByPaymentId(any()),
    ).thenAnswer((_) async => const Result<Order?>.success(null));
  });

  setUpAll(() {
    registerFallbackValue(placed);
  });

  Future<PlaceOrderOutcome> run({String? paymentId}) {
    return useCase.execute(
      address: address,
      config: config,
      paymentId: paymentId,
    );
  }

  test('pays, creates order, then clears cart', () async {
    when(() => cartRepo.getCart()).thenAnswer((_) async => const Result.success(cart));
    when(
      () => paymentRepo.process(amountCents: 11000),
    ).thenAnswer((_) async => const Result.success('pay_1'));
    when(() => orderRepo.create(any())).thenAnswer((_) async => Result.success(placed));
    when(() => cartRepo.clearCart()).thenAnswer((_) async => const Result.success(Unit()));

    final result = await run();

    expect(result, isA<PlaceOrderSuccess>());
    expect((result as PlaceOrderSuccess).order, placed);
    verify(() => paymentRepo.process(amountCents: 11000)).called(1);
    verify(() => orderRepo.create(any())).called(1);
    verify(() => cartRepo.clearCart()).called(1);
  });

  test('empty cart does not pay', () async {
    when(
      () => cartRepo.getCart(),
    ).thenAnswer((_) async => const Result.success(Cart()));

    final result = await run();

    expect(result, isA<PlaceOrderFailure>());
    expect(
      (result as PlaceOrderFailure).failure,
      const Failure.unknown('Your cart is empty'),
    );
    verifyNever(() => paymentRepo.process(amountCents: any(named: 'amountCents')));
    verifyNever(() => orderRepo.create(any()));
    verifyNever(() => cartRepo.clearCart());
  });

  test('out of stock does not pay', () async {
    when(() => cartRepo.getCart()).thenAnswer((_) async => const Result.success(cart));
    when(() => productRepo.getById('p1')).thenAnswer(
      (_) async => const Result.success(
        ProductDetail(
          id: 'p1',
          name: 'Headphones',
          priceCents: 10000,
          imageUrls: [''],
          variants: [ProductVariant(id: 'v1', stockQty: 0, priceCents: 10000)],
        ),
      ),
    );

    final result = await run();

    expect(result, isA<PlaceOrderFailure>());
    expect((result as PlaceOrderFailure).failure, isA<StockFailure>());
    verifyNever(() => paymentRepo.process(amountCents: any(named: 'amountCents')));
    verifyNever(() => orderRepo.create(any()));
  });

  test('price change does not pay', () async {
    when(() => cartRepo.getCart()).thenAnswer((_) async => const Result.success(cart));
    when(() => productRepo.getById('p1')).thenAnswer(
      (_) async => const Result.success(
        ProductDetail(
          id: 'p1',
          name: 'Headphones',
          priceCents: 12000,
          imageUrls: [''],
          variants: [ProductVariant(id: 'v1', stockQty: 5, priceCents: 12000)],
        ),
      ),
    );

    final result = await run();

    expect(result, isA<PlaceOrderFailure>());
    expect(
      (result as PlaceOrderFailure).failure,
      const Failure.unknown('Prices changed. Review your cart and try again.'),
    );
    verifyNever(() => paymentRepo.process(amountCents: any(named: 'amountCents')));
  });

  test('payment failure does not create an order', () async {
    when(() => cartRepo.getCart()).thenAnswer((_) async => const Result.success(cart));
    when(
      () => paymentRepo.process(amountCents: 11000),
    ).thenAnswer((_) async => const Result.failure(Failure.payment()));

    final result = await run();

    expect(result, isA<PlaceOrderFailure>());
    expect((result as PlaceOrderFailure).failure, const Failure.payment());
    expect(result.paymentId, isNull);
    verifyNever(() => orderRepo.create(any()));
    verifyNever(() => cartRepo.clearCart());
  });

  test('order write failure does not clear cart and returns paymentId', () async {
    when(() => cartRepo.getCart()).thenAnswer((_) async => const Result.success(cart));
    when(
      () => paymentRepo.process(amountCents: 11000),
    ).thenAnswer((_) async => const Result.success('pay_1'));
    when(() => orderRepo.create(any())).thenAnswer(
      (_) async => const Result.failure(Failure.server()),
    );

    final result = await run();

    expect(result, isA<PlaceOrderFailure>());
    expect((result as PlaceOrderFailure).failure, const Failure.server());
    expect(result.paymentId, 'pay_1');
    verifyNever(() => cartRepo.clearCart());
  });

  test('retry with paymentId skips pay and reuses existing order', () async {
    when(() => cartRepo.getCart()).thenAnswer((_) async => const Result.success(cart));
    when(
      () => orderRepo.findByPaymentId('pay_1'),
    ).thenAnswer((_) async => Result<Order?>.success(placed));
    when(() => cartRepo.clearCart()).thenAnswer((_) async => const Result.success(Unit()));

    final result = await run(paymentId: 'pay_1');

    expect(result, isA<PlaceOrderSuccess>());
    verifyNever(() => paymentRepo.process(amountCents: any(named: 'amountCents')));
    verifyNever(() => orderRepo.create(any()));
    verify(() => cartRepo.clearCart()).called(1);
  });

  test('clearCart is retried then succeeds', () async {
    when(() => cartRepo.getCart()).thenAnswer((_) async => const Result.success(cart));
    when(
      () => paymentRepo.process(amountCents: 11000),
    ).thenAnswer((_) async => const Result.success('pay_1'));
    when(() => orderRepo.create(any())).thenAnswer((_) async => Result.success(placed));
    var clears = 0;
    when(() => cartRepo.clearCart()).thenAnswer((_) async {
      clears++;
      if (clears < 3) return const Result.failure(Failure.server());
      return const Result.success(Unit());
    });

    final result = await run();

    expect(result, isA<PlaceOrderSuccess>());
    expect(clears, 3);
  });

  test('clearCart failure does not return success', () async {
    when(() => cartRepo.getCart()).thenAnswer((_) async => const Result.success(cart));
    when(
      () => paymentRepo.process(amountCents: 11000),
    ).thenAnswer((_) async => const Result.success('pay_1'));
    when(() => orderRepo.create(any())).thenAnswer((_) async => Result.success(placed));
    when(
      () => cartRepo.clearCart(),
    ).thenAnswer((_) async => const Result.failure(Failure.server()));

    final result = await run();

    expect(result, isA<PlaceOrderFailure>());
    expect((result as PlaceOrderFailure).failure, const Failure.server());
    expect(result.paymentId, 'pay_1');
    verify(() => cartRepo.clearCart()).called(3);
  });
}

extension on PlaceOrderOutcome {
  String? get paymentId => switch (this) {
    PlaceOrderFailure(:final paymentId) => paymentId,
    PlaceOrderSuccess() => null,
  };
}
