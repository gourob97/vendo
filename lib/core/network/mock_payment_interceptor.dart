import 'package:dio/dio.dart';

import '../constants/app_constants.dart';

/// Spark-plan mock: answers `POST /processPayment` locally so checkout
/// does not need Cloud Functions (Blaze).
///
/// Native parallel: a URLProtocol stub / OkHttp interceptor.
class MockPaymentInterceptor extends Interceptor {
  MockPaymentInterceptor({
    this.delay = const Duration(milliseconds: 500),
  });

  final Duration delay;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (!_isProcessPayment(options)) {
      handler.next(options);
      return;
    }

    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }

    final auth = options.headers['Authorization'];
    final token = auth is String ? auth : '';
    if (!token.startsWith('Bearer ') || token.length < 15) {
      handler.reject(_httpError(options, 401, 'Unauthorized'));
      return;
    }

    final amountCents = _readAmount(options.data);
    if (amountCents == null || amountCents <= 0) {
      handler.reject(_httpError(options, 400, 'Invalid amount'));
      return;
    }

    handler.resolve(
      Response<Map<String, dynamic>>(
        requestOptions: options,
        statusCode: 200,
        data: {
          'success': true,
          'paymentId': _paymentId(),
        },
      ),
    );
  }

  static bool _isProcessPayment(RequestOptions options) {
    if (options.method.toUpperCase() != 'POST') return false;
    final path = options.uri.path;
    return path == AppConstants.processPaymentPath ||
        path.endsWith(AppConstants.processPaymentPath);
  }

  static int? _readAmount(Object? data) {
    if (data is! Map) return null;
    final raw = data['amountCents'];
    if (raw is int) return raw;
    if (raw is num) return raw.toInt();
    return null;
  }

  static String _paymentId() {
    return 'pay_${DateTime.now().microsecondsSinceEpoch.toRadixString(36)}';
  }

  static DioException _httpError(
    RequestOptions options,
    int status,
    String message,
  ) {
    return DioException(
      requestOptions: options,
      type: DioExceptionType.badResponse,
      response: _json(options, status, message),
    );
  }

  static Response<Map<String, dynamic>> _json(
    RequestOptions options,
    int status,
    String message,
  ) {
    return Response<Map<String, dynamic>>(
      requestOptions: options,
      statusCode: status,
      data: {'success': false, 'message': message},
    );
  }
}
