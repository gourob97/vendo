import '../../../../core/error/result.dart';
import '../entities/address.dart';

/// Saved addresses under `users/{uid}/addresses`.
abstract class AddressRepository {
  /// Emits the current list on subscribe, then on every Firestore change.
  /// Signed out / missing collection is an empty list, not an error.
  Stream<Result<List<Address>>> watchAddresses();

  Future<Result<Address>> getById(String id);

  /// Creates when [Address.id] is empty; updates otherwise.
  /// When [Address.isDefault] is true, other defaults are unset.
  Future<Result<Unit>> save(Address address);
}
