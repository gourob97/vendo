import '../../../../core/error/result.dart';
import '../entities/promo_banner.dart';

/// Home banners (2.3). Writes stay console / seed (Firestore rules deny client writes).
abstract class BannerRepository {
  /// Active promos for Home. Empty list is success, not an error.
  Future<Result<List<PromoBanner>>> getBanners();
}
