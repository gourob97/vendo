import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/checkout/presentation/cubit/order_confirmation_cubit.dart';
import 'package:vendo/features/orders/domain/entities/order.dart';

import '../../../../helpers/mocks.dart';

void main() {
  const order = Order(
    id: 'oid',
    orderNumber: 'ORD-20260901-OID1',
    userId: 'u1',
    address: OrderAddress(recipientName: 'Ada', line1: 'House 12'),
    subtotalCents: 10000,
    shippingCents: 500,
    taxCents: 500,
    totalCents: 11000,
    paymentId: 'pay_1',
  );

  late MockOrderRepository repo;
  late MockCartRepository cartRepo;

  setUp(() {
    repo = MockOrderRepository();
    cartRepo = MockCartRepository();
    when(
      () => cartRepo.clearCart(),
    ).thenAnswer((_) async => const Result.success(Unit()));
  });

  OrderConfirmationCubit buildCubit() => OrderConfirmationCubit(
    orderRepository: repo,
    cartRepository: cartRepo,
    orderId: 'oid',
  );

  test('load emits order on success and clears cart', () async {
    when(() => repo.getById('oid')).thenAnswer((_) async => const Result.success(order));

    final cubit = buildCubit();
    await cubit.load();

    expect(
      cubit.state,
      const OrderConfirmationState.loaded(orderId: 'oid', order: order),
    );
    verify(() => cartRepo.clearCart()).called(1);
    await cubit.close();
  });

  test('load keeps confirmation and surfaces fetch failure', () async {
    when(
      () => repo.getById('oid'),
    ).thenAnswer((_) async => const Result.failure(Failure.notFound()));

    final cubit = buildCubit();
    await cubit.load();

    expect(
      cubit.state,
      const OrderConfirmationState.loaded(
        orderId: 'oid',
        loadFailure: Failure.notFound(),
      ),
    );
    verify(() => cartRepo.clearCart()).called(1);
    await cubit.close();
  });
}
