import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/exceptions.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/checkout/data/models/checkout_config_dto.dart';
import 'package:vendo/features/checkout/data/repositories/checkout_config_repository_impl.dart';
import 'package:vendo/features/checkout/domain/entities/checkout_config.dart';

import '../../../helpers/mocks.dart';

void main() {
  late MockFirestoreCheckoutConfigDataSource dataSource;
  late CheckoutConfigRepositoryImpl repo;

  const config = CheckoutConfig(shippingCents: 500, taxBps: 500);

  setUp(() {
    dataSource = MockFirestoreCheckoutConfigDataSource();
    repo = CheckoutConfigRepositoryImpl(dataSource);
  });

  test('watchConfig maps DTO to entity', () async {
    when(() => dataSource.watchConfig()).thenAnswer(
      (_) => Stream.value(
        const CheckoutConfigDto(shippingCents: 500, taxBps: 500),
      ),
    );

    final result = await repo.watchConfig().first;
    result.when(
      success: (value) => expect(value, config),
      failure: (_) => fail('expected success'),
    );
  });

  test('watchConfig maps NotFoundException', () async {
    when(
      () => dataSource.watchConfig(),
    ).thenAnswer((_) => Stream.error(const NotFoundException('missing')));

    expect(
      await repo.watchConfig().first,
      const Result<CheckoutConfig>.failure(Failure.notFound('missing')),
    );
  });
}
