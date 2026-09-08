import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/product_sort.dart';
import '../../domain/repositories/product_repository.dart';

part 'product_list_bloc.freezed.dart';
part 'product_list_event.dart';
part 'product_list_state.dart';

/// Route-scoped category product grid (3.2, 3.4, 3.5, 3.6).
class ProductListBloc extends Bloc<ProductListEvent, ProductListState> {
  ProductListBloc({required this.productRepository, required this.categoryId})
    : super(const ProductListState.loading()) {
    on<ProductListStarted>(_onStarted, transformer: restartable());
    on<ProductListRetried>(_onRetried, transformer: restartable());
    on<ProductListSortChanged>(_onSortChanged, transformer: restartable());
    on<ProductListLoadMoreRequested>(_onLoadMore, transformer: droppable());
  }

  final ProductRepository productRepository;
  final String categoryId;

  ProductSort _sort = ProductSort.newest;

  Future<void> _onStarted(
    ProductListStarted event,
    Emitter<ProductListState> emit,
  ) {
    return _loadFirstPage(emit);
  }

  Future<void> _onRetried(
    ProductListRetried event,
    Emitter<ProductListState> emit,
  ) {
    return _loadFirstPage(emit);
  }

  Future<void> _onSortChanged(
    ProductListSortChanged event,
    Emitter<ProductListState> emit,
  ) {
    if (event.sort == state.selectedSort && state is ProductListLoaded) {
      return Future.value();
    }
    _sort = event.sort;
    return _loadFirstPage(emit);
  }

  Future<void> _loadFirstPage(Emitter<ProductListState> emit) async {
    final sort = _sort;
    emit(ProductListState.loading(sort: sort));
    final result = await productRepository.getByCategory(
      categoryId,
      sort: sort,
    );
    if (emit.isDone) return;
    if (sort != _sort) return;
    result.when(
      success: (page) => emit(
        ProductListState.loaded(
          products: page.items,
          nextCursor: page.nextCursor,
          sort: sort,
        ),
      ),
      failure: (failure) => emit(ProductListState.error(failure, sort: sort)),
    );
  }

  Future<void> _onLoadMore(
    ProductListLoadMoreRequested event,
    Emitter<ProductListState> emit,
  ) async {
    final current = state;
    if (current is! ProductListLoaded) return;
    final cursor = current.nextCursor;
    if (cursor == null || current.isLoadingMore) return;

    final requestedSort = current.sort;
    emit(current.copyWith(isLoadingMore: true, loadMoreFailure: null));
    final result = await productRepository.getByCategory(
      categoryId,
      startAfterId: cursor,
      sort: requestedSort,
    );
    if (emit.isDone) return;
    final latest = state;
    if (latest is! ProductListLoaded || latest.sort != requestedSort) return;
    result.when(
      success: (page) {
        final existingIds = {for (final p in latest.products) p.id};
        emit(
          ProductListState.loaded(
            products: [
              ...latest.products,
              for (final product in page.items)
                if (!existingIds.contains(product.id)) product,
            ],
            nextCursor: page.nextCursor,
            sort: requestedSort,
          ),
        );
      },
      failure: (failure) =>
          emit(latest.copyWith(isLoadingMore: false, loadMoreFailure: failure)),
    );
  }
}
