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

  setUp(() {
    repo = MockOrderRepository();
  });

  test('load emits order on success', () async {
    when(() => repo.getById('oid')).thenAnswer((_) async => const Result.success(order));

    final cubit = OrderConfirmationCubit(
      orderRepository: repo,
      orderId: 'oid',
    );
    await cubit.load();

    expect(
      cubit.state,
      const OrderConfirmationState.loaded(orderId: 'oid', order: order),
    );
    await cubit.close();
  });

  test('load still shows confirmation when fetch fails', () async {
    when(
      () => repo.getById('oid'),
    ).thenAnswer((_) async => const Result.failure(Failure.notFound()));

    final cubit = OrderConfirmationCubit(
      orderRepository: repo,
      orderId: 'oid',
    );
    await cubit.load();

    expect(
      cubit.state,
      const OrderConfirmationState.loaded(
        orderId: 'oid',
        loadFailure: Failure.notFound(),
      ),
    );
    await cubit.close();
  });
}
