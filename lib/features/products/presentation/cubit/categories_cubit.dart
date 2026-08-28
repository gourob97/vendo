import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/category.dart';
import '../../domain/repositories/product_repository.dart';

part 'categories_cubit.freezed.dart';
part 'categories_state.dart';

/// Route-scoped Categories tab loader (3.1).
class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit({required this.productRepository})
    : super(const CategoriesState.loading());

  final ProductRepository productRepository;

  Future<void> load() async {
    emit(const CategoriesState.loading());
    final result = await productRepository.getCategories();
    if (isClosed) return;
    result.when(
      success: (categories) => emit(CategoriesState.loaded(categories)),
      failure: (failure) => emit(CategoriesState.error(failure)),
    );
  }
}
