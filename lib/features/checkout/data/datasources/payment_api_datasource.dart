import 'package:dio/dio.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/exceptions.dart';

/// Dio → mock `POST /processPayment` (Spark; no Cloud Function).
class PaymentApiDataSource {
  PaymentApiDataSource(this._dio);

  final Dio _dio;

  Future<String> process({required int amountCents}) async {
    try {
      final response = await _dio.post<dynamic>(
        AppConstants.processPaymentPath,
        data: {'amountCents': amountCents},
      );
      final raw = response.data;
      final data = raw is Map ? Map<Object?, Object?>.from(raw) : null;
      final paymentId = data?['paymentId'];
      if (data?['success'] == true &&
          paymentId is String &&
          paymentId.isNotEmpty) {
        return paymentId;
      }
      throw const PaymentException();
    } on AppException {
      rethrow;
    } on DioException catch (e) {
      throw _mapDio(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  static AppException _mapDio(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
      case DioExceptionType.transformTimeout:
        return const NetworkException();
      case DioExceptionType.badResponse:
        final code = e.response?.statusCode;
        if (code == 401) {
          return const AuthException();
        }
        if (code == 400 || code == 402 || code == 403) {
          return PaymentException(_message(e) ?? 'Payment failed');
        }
        return ServerException(_message(e) ?? 'Server error');
      case DioExceptionType.cancel:
        return const UnknownException('Cancelled');
      case DioExceptionType.badCertificate:
      case DioExceptionType.unknown:
        return NetworkException(e.message ?? 'Network error');
    }
  }

  static String? _message(DioException e) {
    final data = e.response?.data;
    if (data is Map && data['message'] is String) {
      return data['message'] as String;
    }
    return e.message;
  }
}
