import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:stream_transform/stream_transform.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/product_filter.dart';
import '../../domain/repositories/product_repository.dart';

part 'search_bloc.freezed.dart';
part 'search_event.dart';
part 'search_state.dart';

EventTransformer<E> _debounceRestartable<E>(Duration duration) {
  return (events, mapper) =>
      restartable<E>().call(events.debounce(duration), mapper);
}

/// Route-scoped product text search (5.1) with basic filters (5.2–5.4).
class SearchBloc extends Bloc<SearchEvent, SearchState> {
  SearchBloc({required this.productRepository})
    : super(const SearchState.idle()) {
    on<SearchQueryChanged>(
      _onQueryChanged,
      transformer: _debounceRestartable(const Duration(milliseconds: 300)),
    );
    on<SearchCleared>(_onCleared, transformer: restartable());
    on<SearchRetried>(_onRetried, transformer: restartable());
    on<SearchFiltersChanged>(_onFiltersChanged, transformer: restartable());
    on<SearchFiltersCleared>(_onFiltersCleared, transformer: restartable());
  }

  final ProductRepository productRepository;

  String _lastQuery = '';
  ProductFilter _filter = ProductFilter.empty;

  Future<void> _onQueryChanged(
    SearchQueryChanged event,
    Emitter<SearchState> emit,
  ) {
    final query = event.text.trim();
    _lastQuery = query;
    if (query.isEmpty) {
      emit(SearchState.idle(filter: _filter));
      return Future.value();
    }
    return _search(emit, query);
  }

  void _onCleared(SearchCleared event, Emitter<SearchState> emit) {
    _lastQuery = '';
    emit(SearchState.idle(filter: _filter));
  }

  Future<void> _onRetried(
    SearchRetried event,
    Emitter<SearchState> emit,
  ) async {
    final query = _lastQuery;
    if (query.isEmpty) {
      emit(SearchState.idle(filter: _filter));
      return;
    }
    return _search(emit, query);
  }

  Future<void> _onFiltersChanged(
    SearchFiltersChanged event,
    Emitter<SearchState> emit,
  ) {
    if (event.filter == _filter && state is SearchLoaded) {
      return Future.value();
    }
    _filter = event.filter;
    final query = _lastQuery;
    if (query.isEmpty) {
      emit(SearchState.idle(filter: _filter));
      return Future.value();
    }
    return _search(emit, query);
  }

  Future<void> _onFiltersCleared(
    SearchFiltersCleared event,
    Emitter<SearchState> emit,
  ) {
    return _onFiltersChanged(
      const SearchFiltersChanged(ProductFilter.empty),
      emit,
    );
  }

  Future<void> _search(Emitter<SearchState> emit, String query) async {
    final filter = _filter;
    emit(SearchState.loading(filter: filter));
    final result = await productRepository.search(query, filter: filter);
    if (emit.isDone) return;
    if (query != _lastQuery || filter != _filter) return;
    result.when(
      success: (products) => emit(
        SearchState.loaded(products: products, query: query, filter: filter),
      ),
      failure: (failure) => emit(
        SearchState.error(failure: failure, query: query, filter: filter),
      ),
    );
  }
}
