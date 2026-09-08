import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/result.dart';
import '../../domain/entities/promo_banner.dart';
import '../../domain/repositories/banner_repository.dart';
import '../datasources/firestore_banner_datasource.dart';
import '../mappers/promo_banner_mapper.dart';

class BannerRepositoryImpl implements BannerRepository {
  BannerRepositoryImpl(this._dataSource);

  final FirestoreBannerDataSource _dataSource;

  @override
  Future<Result<List<PromoBanner>>> getBanners() async {
    try {
      final dtos = await _dataSource.getBanners();
      return Result.success(dtos.map(PromoBannerMapper.toEntity).toList());
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(e.message));
    } on PermissionException catch (e) {
      return Result.failure(Failure.permission(e.message));
    } on ServerException catch (e) {
      return Result.failure(Failure.server(e.message));
    } on AppException catch (e) {
      return Result.failure(Failure.unknown(e.message));
    } catch (e) {
      return Result.failure(Failure.unknown(e.toString()));
    }
  }
}
