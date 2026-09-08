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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ProductListStarted value)?  started,TResult Function( ProductListLoadMoreRequested value)?  loadMoreRequested,TResult Function( ProductListRetried value)?  retried,TResult Function( ProductListSortChanged value)?  sortChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ProductListStarted() when started != null:
return started(_that);case ProductListLoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested(_that);case ProductListRetried() when retried != null:
return retried(_that);case ProductListSortChanged() when sortChanged != null:
return sortChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ProductListStarted value)  started,required TResult Function( ProductListLoadMoreRequested value)  loadMoreRequested,required TResult Function( ProductListRetried value)  retried,required TResult Function( ProductListSortChanged value)  sortChanged,}){
final _that = this;
switch (_that) {
case ProductListStarted():
return started(_that);case ProductListLoadMoreRequested():
return loadMoreRequested(_that);case ProductListRetried():
return retried(_that);case ProductListSortChanged():
return sortChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ProductListStarted value)?  started,TResult? Function( ProductListLoadMoreRequested value)?  loadMoreRequested,TResult? Function( ProductListRetried value)?  retried,TResult? Function( ProductListSortChanged value)?  sortChanged,}){
final _that = this;
switch (_that) {
case ProductListStarted() when started != null:
return started(_that);case ProductListLoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested(_that);case ProductListRetried() when retried != null:
return retried(_that);case ProductListSortChanged() when sortChanged != null:
return sortChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  loadMoreRequested,TResult Function()?  retried,TResult Function( ProductSort sort)?  sortChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ProductListStarted() when started != null:
return started();case ProductListLoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested();case ProductListRetried() when retried != null:
return retried();case ProductListSortChanged() when sortChanged != null:
return sortChanged(_that.sort);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  loadMoreRequested,required TResult Function()  retried,required TResult Function( ProductSort sort)  sortChanged,}) {final _that = this;
switch (_that) {
case ProductListStarted():
return started();case ProductListLoadMoreRequested():
return loadMoreRequested();case ProductListRetried():
return retried();case ProductListSortChanged():
return sortChanged(_that.sort);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  loadMoreRequested,TResult? Function()?  retried,TResult? Function( ProductSort sort)?  sortChanged,}) {final _that = this;
switch (_that) {
case ProductListStarted() when started != null:
return started();case ProductListLoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested();case ProductListRetried() when retried != null:
return retried();case ProductListSortChanged() when sortChanged != null:
return sortChanged(_that.sort);case _:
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
mixin _$ProductListState {

 ProductSort get sort;
/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductListStateCopyWith<ProductListState> get copyWith => _$ProductListStateCopyWithImpl<ProductListState>(this as ProductListState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListState&&(identical(other.sort, sort) || other.sort == sort));
}


@override
int get hashCode => Object.hash(runtimeType,sort);

@override
String toString() {
  return 'ProductListState(sort: $sort)';
}


}

/// @nodoc
abstract mixin class $ProductListStateCopyWith<$Res>  {
  factory $ProductListStateCopyWith(ProductListState value, $Res Function(ProductListState) _then) = _$ProductListStateCopyWithImpl;
@useResult
$Res call({
 ProductSort sort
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
@pragma('vm:prefer-inline') @override $Res call({Object? sort = null,}) {
  return _then(_self.copyWith(
sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as ProductSort,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ProductSort sort)?  loading,TResult Function( List<Product> products,  String? nextCursor,  ProductSort sort,  bool isLoadingMore,  Failure? loadMoreFailure)?  loaded,TResult Function( Failure failure,  ProductSort sort)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ProductListLoading() when loading != null:
return loading(_that.sort);case ProductListLoaded() when loaded != null:
return loaded(_that.products,_that.nextCursor,_that.sort,_that.isLoadingMore,_that.loadMoreFailure);case ProductListError() when error != null:
return error(_that.failure,_that.sort);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ProductSort sort)  loading,required TResult Function( List<Product> products,  String? nextCursor,  ProductSort sort,  bool isLoadingMore,  Failure? loadMoreFailure)  loaded,required TResult Function( Failure failure,  ProductSort sort)  error,}) {final _that = this;
switch (_that) {
case ProductListLoading():
return loading(_that.sort);case ProductListLoaded():
return loaded(_that.products,_that.nextCursor,_that.sort,_that.isLoadingMore,_that.loadMoreFailure);case ProductListError():
return error(_that.failure,_that.sort);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ProductSort sort)?  loading,TResult? Function( List<Product> products,  String? nextCursor,  ProductSort sort,  bool isLoadingMore,  Failure? loadMoreFailure)?  loaded,TResult? Function( Failure failure,  ProductSort sort)?  error,}) {final _that = this;
switch (_that) {
case ProductListLoading() when loading != null:
return loading(_that.sort);case ProductListLoaded() when loaded != null:
return loaded(_that.products,_that.nextCursor,_that.sort,_that.isLoadingMore,_that.loadMoreFailure);case ProductListError() when error != null:
return error(_that.failure,_that.sort);case _:
  return null;

}
}

}

/// @nodoc


class ProductListLoading extends ProductListState {
  const ProductListLoading({this.sort = ProductSort.newest}): super._();
  

@override@JsonKey() final  ProductSort sort;

/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductListLoadingCopyWith<ProductListLoading> get copyWith => _$ProductListLoadingCopyWithImpl<ProductListLoading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListLoading&&(identical(other.sort, sort) || other.sort == sort));
}


@override
int get hashCode => Object.hash(runtimeType,sort);

@override
String toString() {
  return 'ProductListState.loading(sort: $sort)';
}


}

/// @nodoc
abstract mixin class $ProductListLoadingCopyWith<$Res> implements $ProductListStateCopyWith<$Res> {
  factory $ProductListLoadingCopyWith(ProductListLoading value, $Res Function(ProductListLoading) _then) = _$ProductListLoadingCopyWithImpl;
@override @useResult
$Res call({
 ProductSort sort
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
@override @pragma('vm:prefer-inline') $Res call({Object? sort = null,}) {
  return _then(ProductListLoading(
sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as ProductSort,
  ));
}


}

/// @nodoc


class ProductListLoaded extends ProductListState {
  const ProductListLoaded({required final  List<Product> products, this.nextCursor, this.sort = ProductSort.newest, this.isLoadingMore = false, this.loadMoreFailure}): _products = products,super._();
  

 final  List<Product> _products;
 List<Product> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}

 final  String? nextCursor;
@override@JsonKey() final  ProductSort sort;
@JsonKey() final  bool isLoadingMore;
 final  Failure? loadMoreFailure;

/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductListLoadedCopyWith<ProductListLoaded> get copyWith => _$ProductListLoadedCopyWithImpl<ProductListLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListLoaded&&const DeepCollectionEquality().equals(other._products, _products)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.loadMoreFailure, loadMoreFailure) || other.loadMoreFailure == loadMoreFailure));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_products),nextCursor,sort,isLoadingMore,loadMoreFailure);

@override
String toString() {
  return 'ProductListState.loaded(products: $products, nextCursor: $nextCursor, sort: $sort, isLoadingMore: $isLoadingMore, loadMoreFailure: $loadMoreFailure)';
}


}

/// @nodoc
abstract mixin class $ProductListLoadedCopyWith<$Res> implements $ProductListStateCopyWith<$Res> {
  factory $ProductListLoadedCopyWith(ProductListLoaded value, $Res Function(ProductListLoaded) _then) = _$ProductListLoadedCopyWithImpl;
@override @useResult
$Res call({
 List<Product> products, String? nextCursor, ProductSort sort, bool isLoadingMore, Failure? loadMoreFailure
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
@override @pragma('vm:prefer-inline') $Res call({Object? products = null,Object? nextCursor = freezed,Object? sort = null,Object? isLoadingMore = null,Object? loadMoreFailure = freezed,}) {
  return _then(ProductListLoaded(
products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<Product>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as ProductSort,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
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
  const ProductListError(this.failure, {this.sort = ProductSort.newest}): super._();
  

 final  Failure failure;
@override@JsonKey() final  ProductSort sort;

/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductListErrorCopyWith<ProductListError> get copyWith => _$ProductListErrorCopyWithImpl<ProductListError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListError&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.sort, sort) || other.sort == sort));
}


@override
int get hashCode => Object.hash(runtimeType,failure,sort);

@override
String toString() {
  return 'ProductListState.error(failure: $failure, sort: $sort)';
}


}

/// @nodoc
abstract mixin class $ProductListErrorCopyWith<$Res> implements $ProductListStateCopyWith<$Res> {
  factory $ProductListErrorCopyWith(ProductListError value, $Res Function(ProductListError) _then) = _$ProductListErrorCopyWithImpl;
@override @useResult
$Res call({
 Failure failure, ProductSort sort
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
@override @pragma('vm:prefer-inline') $Res call({Object? failure = null,Object? sort = null,}) {
  return _then(ProductListError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as ProductSort,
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
