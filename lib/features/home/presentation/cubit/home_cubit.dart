import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../../products/domain/entities/product.dart';
import '../../../products/domain/repositories/product_repository.dart';

part 'home_cubit.freezed.dart';
part 'home_state.dart';

/// Route-scoped Home loader (2.1 featured products).
class HomeCubit extends Cubit<HomeState> {
  HomeCubit({required this.productRepository})
    : super(const HomeState.loading());

  final ProductRepository productRepository;

  Future<void> load() async {
    emit(const HomeState.loading());
    final result = await productRepository.getFeatured();
    if (isClosed) return;
    result.when(
      success: (products) => emit(HomeState.loaded(products)),
      failure: (failure) => emit(HomeState.error(failure)),
    );
  }
}
