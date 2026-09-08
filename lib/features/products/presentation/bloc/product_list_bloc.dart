import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/product_filter.dart';
import '../../domain/entities/product_sort.dart';
import '../../domain/repositories/product_repository.dart';

part 'product_list_bloc.freezed.dart';
part 'product_list_event.dart';
part 'product_list_state.dart';

/// Route-scoped category product grid (3.2, 3.4, 3.5, 3.6, 5.3–5.4).
class ProductListBloc extends Bloc<ProductListEvent, ProductListState> {
  ProductListBloc({required this.productRepository, required this.categoryId})
    : super(const ProductListState.loading()) {
    on<ProductListStarted>(_onStarted, transformer: restartable());
    on<ProductListRetried>(_onRetried, transformer: restartable());
    on<ProductListSortChanged>(_onSortChanged, transformer: restartable());
    on<ProductListFiltersChanged>(
      _onFiltersChanged,
      transformer: restartable(),
    );
    on<ProductListFiltersCleared>(
      _onFiltersCleared,
      transformer: restartable(),
    );
    on<ProductListLoadMoreRequested>(_onLoadMore, transformer: droppable());
  }

  final ProductRepository productRepository;
  final String categoryId;

  ProductSort _sort = ProductSort.newest;
  ProductFilter _filter = ProductFilter.empty;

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
    if (event.sort == ProductSort.newest && _filter.hasPriceBounds) {
      return Future.value();
    }
    if (event.sort == state.selectedSort && state is ProductListLoaded) {
      return Future.value();
    }
    _sort = event.sort;
    return _loadFirstPage(emit);
  }

  Future<void> _onFiltersChanged(
    ProductListFiltersChanged event,
    Emitter<ProductListState> emit,
  ) {
    if (event.filter == state.selectedFilter && state is ProductListLoaded) {
      return Future.value();
    }
    _filter = event.filter;
    if (_filter.hasPriceBounds && _sort == ProductSort.newest) {
      _sort = ProductSort.priceLowHigh;
    }
    return _loadFirstPage(emit);
  }

  Future<void> _onFiltersCleared(
    ProductListFiltersCleared event,
    Emitter<ProductListState> emit,
  ) {
    return _onFiltersChanged(
      const ProductListFiltersChanged(ProductFilter.empty),
      emit,
    );
  }

  Future<void> _loadFirstPage(Emitter<ProductListState> emit) async {
    final sort = _sort;
    final filter = _filter;
    emit(ProductListState.loading(sort: sort, filter: filter));
    final result = await productRepository.getByCategory(
      categoryId,
      sort: sort,
      filter: filter,
    );
    if (emit.isDone) return;
    if (sort != _sort || filter != _filter) return;
    result.when(
      success: (page) => emit(
        ProductListState.loaded(
          products: page.items,
          nextCursor: page.nextCursor,
          sort: sort,
          filter: filter,
        ),
      ),
      failure: (failure) =>
          emit(ProductListState.error(failure, sort: sort, filter: filter)),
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
    final requestedFilter = current.filter;
    emit(current.copyWith(isLoadingMore: true, loadMoreFailure: null));
    final result = await productRepository.getByCategory(
      categoryId,
      startAfterId: cursor,
      sort: requestedSort,
      filter: requestedFilter,
    );
    if (emit.isDone) return;
    final latest = state;
    if (latest is! ProductListLoaded ||
        latest.sort != requestedSort ||
        latest.filter != requestedFilter) {
      return;
    }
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
            filter: requestedFilter,
          ),
        );
      },
      failure: (failure) =>
          emit(latest.copyWith(isLoadingMore: false, loadMoreFailure: failure)),
    );
  }
}
