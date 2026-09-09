import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/result.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/firestore_profile_datasource.dart';
import '../mappers/user_profile_mapper.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  ProfileRepositoryImpl(this._dataSource);

  final FirestoreProfileDataSource _dataSource;

  @override
  Future<Result<UserProfile>> getProfile() async {
    try {
      final dto = await _dataSource.getProfile();
      return Result.success(UserProfileMapper.toEntity(dto));
    } on AuthException catch (e) {
      return Result.failure(Failure.auth(e.message));
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(e.message));
    } on PermissionException catch (e) {
      return Result.failure(Failure.permission(e.message));
    } on NotFoundException catch (e) {
      return Result.failure(Failure.notFound(e.message));
    } on ServerException catch (e) {
      return Result.failure(Failure.server(e.message));
    } on AppException catch (e) {
      return Result.failure(Failure.unknown(e.message));
    } catch (e) {
      return Result.failure(Failure.unknown(e.toString()));
    }
  }
}
