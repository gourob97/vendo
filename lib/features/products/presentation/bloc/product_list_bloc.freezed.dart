// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_list_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductListEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductListEvent()';
}


}

/// @nodoc
class $ProductListEventCopyWith<$Res>  {
$ProductListEventCopyWith(ProductListEvent _, $Res Function(ProductListEvent) __);
}


/// Adds pattern-matching-related methods to [ProductListEvent].
extension ProductListEventPatterns on ProductListEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ProductListStarted value)?  started,TResult Function( ProductListLoadMoreRequested value)?  loadMoreRequested,TResult Function( ProductListRetried value)?  retried,TResult Function( ProductListSortChanged value)?  sortChanged,TResult Function( ProductListFiltersChanged value)?  filtersChanged,TResult Function( ProductListFiltersCleared value)?  filtersCleared,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ProductListStarted() when started != null:
return started(_that);case ProductListLoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested(_that);case ProductListRetried() when retried != null:
return retried(_that);case ProductListSortChanged() when sortChanged != null:
return sortChanged(_that);case ProductListFiltersChanged() when filtersChanged != null:
return filtersChanged(_that);case ProductListFiltersCleared() when filtersCleared != null:
return filtersCleared(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ProductListStarted value)  started,required TResult Function( ProductListLoadMoreRequested value)  loadMoreRequested,required TResult Function( ProductListRetried value)  retried,required TResult Function( ProductListSortChanged value)  sortChanged,required TResult Function( ProductListFiltersChanged value)  filtersChanged,required TResult Function( ProductListFiltersCleared value)  filtersCleared,}){
final _that = this;
switch (_that) {
case ProductListStarted():
return started(_that);case ProductListLoadMoreRequested():
return loadMoreRequested(_that);case ProductListRetried():
return retried(_that);case ProductListSortChanged():
return sortChanged(_that);case ProductListFiltersChanged():
return filtersChanged(_that);case ProductListFiltersCleared():
return filtersCleared(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ProductListStarted value)?  started,TResult? Function( ProductListLoadMoreRequested value)?  loadMoreRequested,TResult? Function( ProductListRetried value)?  retried,TResult? Function( ProductListSortChanged value)?  sortChanged,TResult? Function( ProductListFiltersChanged value)?  filtersChanged,TResult? Function( ProductListFiltersCleared value)?  filtersCleared,}){
final _that = this;
switch (_that) {
case ProductListStarted() when started != null:
return started(_that);case ProductListLoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested(_that);case ProductListRetried() when retried != null:
return retried(_that);case ProductListSortChanged() when sortChanged != null:
return sortChanged(_that);case ProductListFiltersChanged() when filtersChanged != null:
return filtersChanged(_that);case ProductListFiltersCleared() when filtersCleared != null:
return filtersCleared(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  loadMoreRequested,TResult Function()?  retried,TResult Function( ProductSort sort)?  sortChanged,TResult Function( ProductFilter filter)?  filtersChanged,TResult Function()?  filtersCleared,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ProductListStarted() when started != null:
return started();case ProductListLoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested();case ProductListRetried() when retried != null:
return retried();case ProductListSortChanged() when sortChanged != null:
return sortChanged(_that.sort);case ProductListFiltersChanged() when filtersChanged != null:
return filtersChanged(_that.filter);case ProductListFiltersCleared() when filtersCleared != null:
return filtersCleared();case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  loadMoreRequested,required TResult Function()  retried,required TResult Function( ProductSort sort)  sortChanged,required TResult Function( ProductFilter filter)  filtersChanged,required TResult Function()  filtersCleared,}) {final _that = this;
switch (_that) {
case ProductListStarted():
return started();case ProductListLoadMoreRequested():
return loadMoreRequested();case ProductListRetried():
return retried();case ProductListSortChanged():
return sortChanged(_that.sort);case ProductListFiltersChanged():
return filtersChanged(_that.filter);case ProductListFiltersCleared():
return filtersCleared();}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  loadMoreRequested,TResult? Function()?  retried,TResult? Function( ProductSort sort)?  sortChanged,TResult? Function( ProductFilter filter)?  filtersChanged,TResult? Function()?  filtersCleared,}) {final _that = this;
switch (_that) {
case ProductListStarted() when started != null:
return started();case ProductListLoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested();case ProductListRetried() when retried != null:
return retried();case ProductListSortChanged() when sortChanged != null:
return sortChanged(_that.sort);case ProductListFiltersChanged() when filtersChanged != null:
return filtersChanged(_that.filter);case ProductListFiltersCleared() when filtersCleared != null:
return filtersCleared();case _:
  return null;

}
}

}

/// @nodoc


class ProductListStarted implements ProductListEvent {
  const ProductListStarted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductListEvent.started()';
}


}




/// @nodoc


class ProductListLoadMoreRequested implements ProductListEvent {
  const ProductListLoadMoreRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListLoadMoreRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductListEvent.loadMoreRequested()';
}


}




/// @nodoc


class ProductListRetried implements ProductListEvent {
  const ProductListRetried();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListRetried);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductListEvent.retried()';
}


}




/// @nodoc


class ProductListSortChanged implements ProductListEvent {
  const ProductListSortChanged(this.sort);
  

 final  ProductSort sort;

/// Create a copy of ProductListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductListSortChangedCopyWith<ProductListSortChanged> get copyWith => _$ProductListSortChangedCopyWithImpl<ProductListSortChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListSortChanged&&(identical(other.sort, sort) || other.sort == sort));
}


@override
int get hashCode => Object.hash(runtimeType,sort);

@override
String toString() {
  return 'ProductListEvent.sortChanged(sort: $sort)';
}


}

/// @nodoc
abstract mixin class $ProductListSortChangedCopyWith<$Res> implements $ProductListEventCopyWith<$Res> {
  factory $ProductListSortChangedCopyWith(ProductListSortChanged value, $Res Function(ProductListSortChanged) _then) = _$ProductListSortChangedCopyWithImpl;
@useResult
$Res call({
 ProductSort sort
});




}
/// @nodoc
class _$ProductListSortChangedCopyWithImpl<$Res>
    implements $ProductListSortChangedCopyWith<$Res> {
  _$ProductListSortChangedCopyWithImpl(this._self, this._then);

  final ProductListSortChanged _self;
  final $Res Function(ProductListSortChanged) _then;

/// Create a copy of ProductListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sort = null,}) {
  return _then(ProductListSortChanged(
null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as ProductSort,
  ));
}


}

/// @nodoc


class ProductListFiltersChanged implements ProductListEvent {
  const ProductListFiltersChanged(this.filter);
  

 final  ProductFilter filter;

/// Create a copy of ProductListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductListFiltersChangedCopyWith<ProductListFiltersChanged> get copyWith => _$ProductListFiltersChangedCopyWithImpl<ProductListFiltersChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListFiltersChanged&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode => Object.hash(runtimeType,filter);

@override
String toString() {
  return 'ProductListEvent.filtersChanged(filter: $filter)';
}


}

/// @nodoc
abstract mixin class $ProductListFiltersChangedCopyWith<$Res> implements $ProductListEventCopyWith<$Res> {
  factory $ProductListFiltersChangedCopyWith(ProductListFiltersChanged value, $Res Function(ProductListFiltersChanged) _then) = _$ProductListFiltersChangedCopyWithImpl;
@useResult
$Res call({
 ProductFilter filter
});




}
/// @nodoc
class _$ProductListFiltersChangedCopyWithImpl<$Res>
    implements $ProductListFiltersChangedCopyWith<$Res> {
  _$ProductListFiltersChangedCopyWithImpl(this._self, this._then);

  final ProductListFiltersChanged _self;
  final $Res Function(ProductListFiltersChanged) _then;

/// Create a copy of ProductListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filter = null,}) {
  return _then(ProductListFiltersChanged(
null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as ProductFilter,
  ));
}


}

/// @nodoc


class ProductListFiltersCleared implements ProductListEvent {
  const ProductListFiltersCleared();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListFiltersCleared);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductListEvent.filtersCleared()';
}


}




/// @nodoc
mixin _$ProductListState {

 ProductSort get sort; ProductFilter get filter;
/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductListStateCopyWith<ProductListState> get copyWith => _$ProductListStateCopyWithImpl<ProductListState>(this as ProductListState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListState&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode => Object.hash(runtimeType,sort,filter);

@override
String toString() {
  return 'ProductListState(sort: $sort, filter: $filter)';
}


}

/// @nodoc
abstract mixin class $ProductListStateCopyWith<$Res>  {
  factory $ProductListStateCopyWith(ProductListState value, $Res Function(ProductListState) _then) = _$ProductListStateCopyWithImpl;
@useResult
$Res call({
 ProductSort sort, ProductFilter filter
});




}
/// @nodoc
class _$ProductListStateCopyWithImpl<$Res>
    implements $ProductListStateCopyWith<$Res> {
  _$ProductListStateCopyWithImpl(this._self, this._then);

  final ProductListState _self;
  final $Res Function(ProductListState) _then;

/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sort = null,Object? filter = null,}) {
  return _then(_self.copyWith(
sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as ProductSort,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as ProductFilter,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductListState].
extension ProductListStatePatterns on ProductListState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ProductListLoading value)?  loading,TResult Function( ProductListLoaded value)?  loaded,TResult Function( ProductListError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ProductListLoading() when loading != null:
return loading(_that);case ProductListLoaded() when loaded != null:
return loaded(_that);case ProductListError() when error != null:
return error(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ProductListLoading value)  loading,required TResult Function( ProductListLoaded value)  loaded,required TResult Function( ProductListError value)  error,}){
final _that = this;
switch (_that) {
case ProductListLoading():
return loading(_that);case ProductListLoaded():
return loaded(_that);case ProductListError():
return error(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ProductListLoading value)?  loading,TResult? Function( ProductListLoaded value)?  loaded,TResult? Function( ProductListError value)?  error,}){
final _that = this;
switch (_that) {
case ProductListLoading() when loading != null:
return loading(_that);case ProductListLoaded() when loaded != null:
return loaded(_that);case ProductListError() when error != null:
return error(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ProductSort sort,  ProductFilter filter)?  loading,TResult Function( List<Product> products,  String? nextCursor,  ProductSort sort,  ProductFilter filter,  bool isLoadingMore,  Failure? loadMoreFailure)?  loaded,TResult Function( Failure failure,  ProductSort sort,  ProductFilter filter)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ProductListLoading() when loading != null:
return loading(_that.sort,_that.filter);case ProductListLoaded() when loaded != null:
return loaded(_that.products,_that.nextCursor,_that.sort,_that.filter,_that.isLoadingMore,_that.loadMoreFailure);case ProductListError() when error != null:
return error(_that.failure,_that.sort,_that.filter);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ProductSort sort,  ProductFilter filter)  loading,required TResult Function( List<Product> products,  String? nextCursor,  ProductSort sort,  ProductFilter filter,  bool isLoadingMore,  Failure? loadMoreFailure)  loaded,required TResult Function( Failure failure,  ProductSort sort,  ProductFilter filter)  error,}) {final _that = this;
switch (_that) {
case ProductListLoading():
return loading(_that.sort,_that.filter);case ProductListLoaded():
return loaded(_that.products,_that.nextCursor,_that.sort,_that.filter,_that.isLoadingMore,_that.loadMoreFailure);case ProductListError():
return error(_that.failure,_that.sort,_that.filter);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ProductSort sort,  ProductFilter filter)?  loading,TResult? Function( List<Product> products,  String? nextCursor,  ProductSort sort,  ProductFilter filter,  bool isLoadingMore,  Failure? loadMoreFailure)?  loaded,TResult? Function( Failure failure,  ProductSort sort,  ProductFilter filter)?  error,}) {final _that = this;
switch (_that) {
case ProductListLoading() when loading != null:
return loading(_that.sort,_that.filter);case ProductListLoaded() when loaded != null:
return loaded(_that.products,_that.nextCursor,_that.sort,_that.filter,_that.isLoadingMore,_that.loadMoreFailure);case ProductListError() when error != null:
return error(_that.failure,_that.sort,_that.filter);case _:
  return null;

}
}

}

/// @nodoc


class ProductListLoading extends ProductListState {
  const ProductListLoading({this.sort = ProductSort.newest, this.filter = ProductFilter.empty}): super._();
  

@override@JsonKey() final  ProductSort sort;
@override@JsonKey() final  ProductFilter filter;

/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductListLoadingCopyWith<ProductListLoading> get copyWith => _$ProductListLoadingCopyWithImpl<ProductListLoading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListLoading&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode => Object.hash(runtimeType,sort,filter);

@override
String toString() {
  return 'ProductListState.loading(sort: $sort, filter: $filter)';
}


}

/// @nodoc
abstract mixin class $ProductListLoadingCopyWith<$Res> implements $ProductListStateCopyWith<$Res> {
  factory $ProductListLoadingCopyWith(ProductListLoading value, $Res Function(ProductListLoading) _then) = _$ProductListLoadingCopyWithImpl;
@override @useResult
$Res call({
 ProductSort sort, ProductFilter filter
});




}
/// @nodoc
class _$ProductListLoadingCopyWithImpl<$Res>
    implements $ProductListLoadingCopyWith<$Res> {
  _$ProductListLoadingCopyWithImpl(this._self, this._then);

  final ProductListLoading _self;
  final $Res Function(ProductListLoading) _then;

/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sort = null,Object? filter = null,}) {
  return _then(ProductListLoading(
sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as ProductSort,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as ProductFilter,
  ));
}


}

/// @nodoc


class ProductListLoaded extends ProductListState {
  const ProductListLoaded({required final  List<Product> products, this.nextCursor, this.sort = ProductSort.newest, this.filter = ProductFilter.empty, this.isLoadingMore = false, this.loadMoreFailure}): _products = products,super._();
  

 final  List<Product> _products;
 List<Product> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}

 final  String? nextCursor;
@override@JsonKey() final  ProductSort sort;
@override@JsonKey() final  ProductFilter filter;
@JsonKey() final  bool isLoadingMore;
 final  Failure? loadMoreFailure;

/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductListLoadedCopyWith<ProductListLoaded> get copyWith => _$ProductListLoadedCopyWithImpl<ProductListLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListLoaded&&const DeepCollectionEquality().equals(other._products, _products)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.loadMoreFailure, loadMoreFailure) || other.loadMoreFailure == loadMoreFailure));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_products),nextCursor,sort,filter,isLoadingMore,loadMoreFailure);

@override
String toString() {
  return 'ProductListState.loaded(products: $products, nextCursor: $nextCursor, sort: $sort, filter: $filter, isLoadingMore: $isLoadingMore, loadMoreFailure: $loadMoreFailure)';
}


}

/// @nodoc
abstract mixin class $ProductListLoadedCopyWith<$Res> implements $ProductListStateCopyWith<$Res> {
  factory $ProductListLoadedCopyWith(ProductListLoaded value, $Res Function(ProductListLoaded) _then) = _$ProductListLoadedCopyWithImpl;
@override @useResult
$Res call({
 List<Product> products, String? nextCursor, ProductSort sort, ProductFilter filter, bool isLoadingMore, Failure? loadMoreFailure
});


$FailureCopyWith<$Res>? get loadMoreFailure;

}
/// @nodoc
class _$ProductListLoadedCopyWithImpl<$Res>
    implements $ProductListLoadedCopyWith<$Res> {
  _$ProductListLoadedCopyWithImpl(this._self, this._then);

  final ProductListLoaded _self;
  final $Res Function(ProductListLoaded) _then;

/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? products = null,Object? nextCursor = freezed,Object? sort = null,Object? filter = null,Object? isLoadingMore = null,Object? loadMoreFailure = freezed,}) {
  return _then(ProductListLoaded(
products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<Product>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as ProductSort,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as ProductFilter,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,loadMoreFailure: freezed == loadMoreFailure ? _self.loadMoreFailure : loadMoreFailure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get loadMoreFailure {
    if (_self.loadMoreFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.loadMoreFailure!, (value) {
    return _then(_self.copyWith(loadMoreFailure: value));
  });
}
}

/// @nodoc


class ProductListError extends ProductListState {
  const ProductListError(this.failure, {this.sort = ProductSort.newest, this.filter = ProductFilter.empty}): super._();
  

 final  Failure failure;
@override@JsonKey() final  ProductSort sort;
@override@JsonKey() final  ProductFilter filter;

/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductListErrorCopyWith<ProductListError> get copyWith => _$ProductListErrorCopyWithImpl<ProductListError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListError&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode => Object.hash(runtimeType,failure,sort,filter);

@override
String toString() {
  return 'ProductListState.error(failure: $failure, sort: $sort, filter: $filter)';
}


}

/// @nodoc
abstract mixin class $ProductListErrorCopyWith<$Res> implements $ProductListStateCopyWith<$Res> {
  factory $ProductListErrorCopyWith(ProductListError value, $Res Function(ProductListError) _then) = _$ProductListErrorCopyWithImpl;
@override @useResult
$Res call({
 Failure failure, ProductSort sort, ProductFilter filter
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$ProductListErrorCopyWithImpl<$Res>
    implements $ProductListErrorCopyWith<$Res> {
  _$ProductListErrorCopyWithImpl(this._self, this._then);

  final ProductListError _self;
  final $Res Function(ProductListError) _then;

/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failure = null,Object? sort = null,Object? filter = null,}) {
  return _then(ProductListError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as ProductSort,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as ProductFilter,
  ));
}

/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res> get failure {
  
  return $FailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
