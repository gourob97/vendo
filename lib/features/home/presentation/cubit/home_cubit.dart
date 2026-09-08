import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../../products/domain/entities/category.dart';
import '../../../products/domain/entities/product.dart';
import '../../../products/domain/repositories/product_repository.dart';
import '../../domain/entities/promo_banner.dart';
import '../../domain/repositories/banner_repository.dart';

part 'home_cubit.freezed.dart';
part 'home_state.dart';

/// Route-scoped Home loader (2.1 featured, 2.2 shortcuts, 2.3 banners).
class HomeCubit extends Cubit<HomeState> {
  HomeCubit({
    required this.productRepository,
    required this.bannerRepository,
  }) : super(const HomeState.loading());

  final ProductRepository productRepository;
  final BannerRepository bannerRepository;

  Future<void> load() async {
    emit(const HomeState.loading());
    await _emitFromFetch();
  }

  /// Pull-to-refresh (2.4). Keeps current tiles; does not emit [HomeLoading].
  Future<void> refresh() async {
    final current = state;
    if (current is! HomeLoaded) {
      await load();
      return;
    }
    emit(current.copyWith(refreshFailure: null));
    await _emitFromFetch(keepOnFailure: true);
  }

  Future<void> _emitFromFetch({bool keepOnFailure = false}) async {
    final previous = state;
    final featuredFuture = productRepository.getFeatured();
    final categoriesFuture = productRepository.getCategories();
    final bannersFuture = bannerRepository.getBanners();
    final featuredResult = await featuredFuture;
    final categoriesResult = await categoriesFuture;
    final bannersResult = await bannersFuture;
    if (isClosed) return;

    featuredResult.when(
      success: (featured) {
        categoriesResult.when(
          success: (categories) {
            final banners = bannersResult.when(
              success: (data) => data,
              failure: (_) {
                if (previous is HomeLoaded) return previous.banners;
                return const <PromoBanner>[];
              },
            );
            emit(HomeState.loaded(featured, categories, banners));
          },
          failure: (failure) =>
              _emitFetchFailure(previous, failure, keepOnFailure),
        );
      },
      failure: (failure) => _emitFetchFailure(previous, failure, keepOnFailure),
    );
  }

  void _emitFetchFailure(
    HomeState previous,
    Failure failure,
    bool keepOnFailure,
  ) {
    if (keepOnFailure && previous is HomeLoaded) {
      emit(previous.copyWith(refreshFailure: failure));
    } else {
      emit(HomeState.error(failure));
    }
  }
}
