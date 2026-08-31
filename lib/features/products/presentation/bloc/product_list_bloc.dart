import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';

part 'product_list_bloc.freezed.dart';
part 'product_list_event.dart';
part 'product_list_state.dart';

/// Route-scoped category product grid (3.2, 3.4, 3.5).
class ProductListBloc extends Bloc<ProductListEvent, ProductListState> {
  ProductListBloc({required this.productRepository, required this.categoryId})
    : super(const ProductListState.loading()) {
    on<ProductListStarted>(_onStarted, transformer: restartable());
    on<ProductListRetried>(_onRetried, transformer: restartable());
    on<ProductListLoadMoreRequested>(_onLoadMore, transformer: droppable());
  }

  final ProductRepository productRepository;
  final String categoryId;

  Future<void> _onStarted(
    ProductListStarted event,
    Emitter<ProductListState> emit,
  ) async {
    emit(const ProductListState.loading());
    final result = await productRepository.getByCategory(categoryId);
    if (emit.isDone) return;
    result.when(
      success: (page) => emit(
        ProductListState.loaded(
          products: page.items,
          nextCursor: page.nextCursor,
        ),
      ),
      failure: (failure) => emit(ProductListState.error(failure)),
    );
  }

  Future<void> _onRetried(
    ProductListRetried event,
    Emitter<ProductListState> emit,
  ) {
    return _onStarted(const ProductListStarted(), emit);
  }

  Future<void> _onLoadMore(
    ProductListLoadMoreRequested event,
    Emitter<ProductListState> emit,
  ) async {
    final current = state;
    if (current is! ProductListLoaded) return;
    final cursor = current.nextCursor;
    if (cursor == null || current.isLoadingMore) return;

    emit(current.copyWith(isLoadingMore: true, loadMoreFailure: null));
    final result = await productRepository.getByCategory(
      categoryId,
      startAfterId: cursor,
    );
    if (emit.isDone) return;
    result.when(
      success: (page) {
        final existingIds = {for (final p in current.products) p.id};
        emit(
          ProductListState.loaded(
            products: [
              ...current.products,
              for (final product in page.items)
                if (!existingIds.contains(product.id)) product,
            ],
            nextCursor: page.nextCursor,
          ),
        );
      },
      failure: (failure) => emit(
        current.copyWith(isLoadingMore: false, loadMoreFailure: failure),
      ),
    );
  }
}
