import '../../../../core/error/result.dart';

/// Mock payment via Dio (Spark interceptor, not a Cloud Function).
abstract class PaymentRepository {
  Future<Result<String>> process({required int amountCents});
}
