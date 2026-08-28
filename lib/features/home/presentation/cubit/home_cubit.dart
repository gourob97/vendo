import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../../products/domain/entities/category.dart';
import '../../../products/domain/entities/product.dart';
import '../../../products/domain/repositories/product_repository.dart';

part 'home_cubit.freezed.dart';
part 'home_state.dart';

/// Route-scoped Home loader (2.1 featured, 2.2 category shortcuts).
class HomeCubit extends Cubit<HomeState> {
  HomeCubit({required this.productRepository})
    : super(const HomeState.loading());

  final ProductRepository productRepository;

  Future<void> load() async {
    emit(const HomeState.loading());
    final featuredFuture = productRepository.getFeatured();
    final categoriesFuture = productRepository.getCategories();
    final featuredResult = await featuredFuture;
    final categoriesResult = await categoriesFuture;
    if (isClosed) return;

    featuredResult.when(
      success: (featured) {
        categoriesResult.when(
          success: (categories) => emit(HomeState.loaded(featured, categories)),
          failure: (failure) => emit(HomeState.error(failure)),
        );
      },
      failure: (failure) => emit(HomeState.error(failure)),
    );
  }
}
