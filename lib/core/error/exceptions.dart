/// Low-level exceptions thrown by DataSources.
///
/// Repositories catch these and map them to [Failure].
sealed class AppException implements Exception {
  const AppException(this.message);

  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

final class NetworkException extends AppException {
  const NetworkException([super.message = 'Network error']);
}

final class AuthException extends AppException {
  const AuthException([super.message = 'Auth error']);
}

/// User dismissed the Google account picker — not a failure.
final class AuthCancelledException extends AppException {
  const AuthCancelledException([super.message = 'Cancelled']);
}

final class ServerException extends AppException {
  const ServerException([super.message = 'Server error']);
}

final class NotFoundException extends AppException {
  const NotFoundException([super.message = 'Not found']);
}

final class StockException extends AppException {
  const StockException([super.message = 'Not enough stock']);
}

final class PermissionException extends AppException {
  const PermissionException([super.message = 'Permission denied']);
}

final class PaymentException extends AppException {
  const PaymentException([super.message = 'Payment failed']);
}

final class UnknownException extends AppException {
  const UnknownException([super.message = 'Unknown error']);
}
