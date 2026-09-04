import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:stream_transform/stream_transform.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';

part 'search_bloc.freezed.dart';
part 'search_event.dart';
part 'search_state.dart';

EventTransformer<E> _debounceRestartable<E>(Duration duration) {
  return (events, mapper) =>
      restartable<E>().call(events.debounce(duration), mapper);
}

/// Route-scoped product text search (5.1).
class SearchBloc extends Bloc<SearchEvent, SearchState> {
  SearchBloc({required this.productRepository})
    : super(const SearchState.idle()) {
    on<SearchQueryChanged>(
      _onQueryChanged,
      transformer: _debounceRestartable(const Duration(milliseconds: 300)),
    );
    on<SearchCleared>(_onCleared, transformer: restartable());
    on<SearchRetried>(_onRetried, transformer: restartable());
  }

  final ProductRepository productRepository;

  String _lastQuery = '';

  Future<void> _onQueryChanged(
    SearchQueryChanged event,
    Emitter<SearchState> emit,
  ) async {
    final query = event.text.trim();
    _lastQuery = query;
    if (query.isEmpty) {
      emit(const SearchState.idle());
      return;
    }

    emit(const SearchState.loading());
    final result = await productRepository.search(query);
    if (emit.isDone) return;
    result.when(
      success: (products) =>
          emit(SearchState.loaded(products: products, query: query)),
      failure: (failure) =>
          emit(SearchState.error(failure: failure, query: query)),
    );
  }

  void _onCleared(SearchCleared event, Emitter<SearchState> emit) {
    _lastQuery = '';
    emit(const SearchState.idle());
  }

  Future<void> _onRetried(
    SearchRetried event,
    Emitter<SearchState> emit,
  ) async {
    final query = _lastQuery;
    if (query.isEmpty) {
      emit(const SearchState.idle());
      return;
    }

    emit(const SearchState.loading());
    final result = await productRepository.search(query);
    if (emit.isDone) return;
    result.when(
      success: (products) =>
          emit(SearchState.loaded(products: products, query: query)),
      failure: (failure) =>
          emit(SearchState.error(failure: failure, query: query)),
    );
  }
}
