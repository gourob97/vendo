import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/exceptions.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/checkout/data/repositories/payment_repository_impl.dart';

import '../../../helpers/mocks.dart';

void main() {
  late MockPaymentApiDataSource dataSource;
  late PaymentRepositoryImpl repo;

  setUp(() {
    dataSource = MockPaymentApiDataSource();
    repo = PaymentRepositoryImpl(dataSource);
  });

  test('process returns payment id', () async {
    when(
      () => dataSource.process(amountCents: 11000),
    ).thenAnswer((_) async => 'pay_1');

    expect(
      await repo.process(amountCents: 11000),
      const Result<String>.success('pay_1'),
    );
  });

  test('maps PaymentException', () async {
    when(
      () => dataSource.process(amountCents: 11000),
    ).thenThrow(const PaymentException('declined'));

    expect(
      await repo.process(amountCents: 11000),
      const Result<String>.failure(Failure.payment('declined')),
    );
  });

  test('maps NetworkException', () async {
    when(
      () => dataSource.process(amountCents: 11000),
    ).thenThrow(const NetworkException());

    expect(
      await repo.process(amountCents: 11000),
      const Result<String>.failure(Failure.network('Network error')),
    );
  });
}
