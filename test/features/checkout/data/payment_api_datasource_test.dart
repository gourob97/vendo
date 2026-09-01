import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vendo/core/error/exceptions.dart';
import 'package:vendo/core/network/dio_client.dart';
import 'package:vendo/features/checkout/data/datasources/payment_api_datasource.dart';

void main() {
  late Dio dio;
  late PaymentApiDataSource dataSource;

  setUp(() {
    dio = createDioClient(mockPaymentDelay: Duration.zero);
    dio.interceptors.insert(
      0,
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.headers['Authorization'] = 'Bearer test-token-value';
          handler.next(options);
        },
      ),
    );
    dataSource = PaymentApiDataSource(dio);
  });

  test('returns a payment id without hitting the network', () async {
    final id = await dataSource.process(amountCents: 11000);
    expect(id, startsWith('pay_'));
  });

  test('invalid amount maps to PaymentException', () async {
    expect(
      () => dataSource.process(amountCents: 0),
      throwsA(isA<PaymentException>()),
    );
  });

  test('missing bearer maps to AuthException', () async {
    final bare = createDioClient(mockPaymentDelay: Duration.zero);
    final source = PaymentApiDataSource(bare);

    expect(
      () => source.process(amountCents: 11000),
      throwsA(isA<AuthException>()),
    );
  });
}
