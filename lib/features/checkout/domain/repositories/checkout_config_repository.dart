import '../../../../core/error/result.dart';
import '../entities/checkout_config.dart';

/// Global `config/checkout` (shipping + tax). Client read-only.
abstract class CheckoutConfigRepository {
  /// Emits on subscribe, then whenever the doc changes.
  Stream<Result<CheckoutConfig>> watchConfig();
}
