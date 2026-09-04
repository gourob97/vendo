// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_list_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrderListEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderListEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OrderListEvent()';
}


}

/// @nodoc
class $OrderListEventCopyWith<$Res>  {
$OrderListEventCopyWith(OrderListEvent _, $Res Function(OrderListEvent) __);
}


/// Adds pattern-matching-related methods to [OrderListEvent].
extension OrderListEventPatterns on OrderListEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OrderListStarted value)?  started,TResult Function( OrderListLoadMoreRequested value)?  loadMoreRequested,TResult Function( OrderListRetried value)?  retried,TResult Function( OrderListRefreshRequested value)?  refreshRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OrderListStarted() when started != null:
return started(_that);case OrderListLoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested(_that);case OrderListRetried() when retried != null:
return retried(_that);case OrderListRefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OrderListStarted value)  started,required TResult Function( OrderListLoadMoreRequested value)  loadMoreRequested,required TResult Function( OrderListRetried value)  retried,required TResult Function( OrderListRefreshRequested value)  refreshRequested,}){
final _that = this;
switch (_that) {
case OrderListStarted():
return started(_that);case OrderListLoadMoreRequested():
return loadMoreRequested(_that);case OrderListRetried():
return retried(_that);case OrderListRefreshRequested():
return refreshRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OrderListStarted value)?  started,TResult? Function( OrderListLoadMoreRequested value)?  loadMoreRequested,TResult? Function( OrderListRetried value)?  retried,TResult? Function( OrderListRefreshRequested value)?  refreshRequested,}){
final _that = this;
switch (_that) {
case OrderListStarted() when started != null:
return started(_that);case OrderListLoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested(_that);case OrderListRetried() when retried != null:
return retried(_that);case OrderListRefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  loadMoreRequested,TResult Function()?  retried,TResult Function()?  refreshRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OrderListStarted() when started != null:
return started();case OrderListLoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested();case OrderListRetried() when retried != null:
return retried();case OrderListRefreshRequested() when refreshRequested != null:
return refreshRequested();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  loadMoreRequested,required TResult Function()  retried,required TResult Function()  refreshRequested,}) {final _that = this;
switch (_that) {
case OrderListStarted():
return started();case OrderListLoadMoreRequested():
return loadMoreRequested();case OrderListRetried():
return retried();case OrderListRefreshRequested():
return refreshRequested();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  loadMoreRequested,TResult? Function()?  retried,TResult? Function()?  refreshRequested,}) {final _that = this;
switch (_that) {
case OrderListStarted() when started != null:
return started();case OrderListLoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested();case OrderListRetried() when retried != null:
return retried();case OrderListRefreshRequested() when refreshRequested != null:
return refreshRequested();case _:
  return null;

}
}

}

/// @nodoc


class OrderListStarted implements OrderListEvent {
  const OrderListStarted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderListStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OrderListEvent.started()';
}


}




/// @nodoc


class OrderListLoadMoreRequested implements OrderListEvent {
  const OrderListLoadMoreRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderListLoadMoreRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OrderListEvent.loadMoreRequested()';
}


}




/// @nodoc


class OrderListRetried implements OrderListEvent {
  const OrderListRetried();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderListRetried);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OrderListEvent.retried()';
}


}




/// @nodoc


class OrderListRefreshRequested implements OrderListEvent {
  const OrderListRefreshRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderListRefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OrderListEvent.refreshRequested()';
}


}




/// @nodoc
mixin _$OrderListState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderListState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OrderListState()';
}


}

/// @nodoc
class $OrderListStateCopyWith<$Res>  {
$OrderListStateCopyWith(OrderListState _, $Res Function(OrderListState) __);
}


/// Adds pattern-matching-related methods to [OrderListState].
extension OrderListStatePatterns on OrderListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OrderListLoading value)?  loading,TResult Function( OrderListLoaded value)?  loaded,TResult Function( OrderListError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OrderListLoading() when loading != null:
return loading(_that);case OrderListLoaded() when loaded != null:
return loaded(_that);case OrderListError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OrderListLoading value)  loading,required TResult Function( OrderListLoaded value)  loaded,required TResult Function( OrderListError value)  error,}){
final _that = this;
switch (_that) {
case OrderListLoading():
return loading(_that);case OrderListLoaded():
return loaded(_that);case OrderListError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OrderListLoading value)?  loading,TResult? Function( OrderListLoaded value)?  loaded,TResult? Function( OrderListError value)?  error,}){
final _that = this;
switch (_that) {
case OrderListLoading() when loading != null:
return loading(_that);case OrderListLoaded() when loaded != null:
return loaded(_that);case OrderListError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<Order> orders,  String? nextCursor,  bool isLoadingMore,  Failure? loadMoreFailure,  bool isRefreshing,  Failure? refreshFailure)?  loaded,TResult Function( Failure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OrderListLoading() when loading != null:
return loading();case OrderListLoaded() when loaded != null:
return loaded(_that.orders,_that.nextCursor,_that.isLoadingMore,_that.loadMoreFailure,_that.isRefreshing,_that.refreshFailure);case OrderListError() when error != null:
return error(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<Order> orders,  String? nextCursor,  bool isLoadingMore,  Failure? loadMoreFailure,  bool isRefreshing,  Failure? refreshFailure)  loaded,required TResult Function( Failure failure)  error,}) {final _that = this;
switch (_that) {
case OrderListLoading():
return loading();case OrderListLoaded():
return loaded(_that.orders,_that.nextCursor,_that.isLoadingMore,_that.loadMoreFailure,_that.isRefreshing,_that.refreshFailure);case OrderListError():
return error(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<Order> orders,  String? nextCursor,  bool isLoadingMore,  Failure? loadMoreFailure,  bool isRefreshing,  Failure? refreshFailure)?  loaded,TResult? Function( Failure failure)?  error,}) {final _that = this;
switch (_that) {
case OrderListLoading() when loading != null:
return loading();case OrderListLoaded() when loaded != null:
return loaded(_that.orders,_that.nextCursor,_that.isLoadingMore,_that.loadMoreFailure,_that.isRefreshing,_that.refreshFailure);case OrderListError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class OrderListLoading implements OrderListState {
  const OrderListLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderListLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OrderListState.loading()';
}


}




/// @nodoc


class OrderListLoaded implements OrderListState {
  const OrderListLoaded({required final  List<Order> orders, this.nextCursor, this.isLoadingMore = false, this.loadMoreFailure, this.isRefreshing = false, this.refreshFailure}): _orders = orders;
  

 final  List<Order> _orders;
 List<Order> get orders {
  if (_orders is EqualUnmodifiableListView) return _orders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_orders);
}

 final  String? nextCursor;
@JsonKey() final  bool isLoadingMore;
 final  Failure? loadMoreFailure;
@JsonKey() final  bool isRefreshing;
 final  Failure? refreshFailure;

/// Create a copy of OrderListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderListLoadedCopyWith<OrderListLoaded> get copyWith => _$OrderListLoadedCopyWithImpl<OrderListLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderListLoaded&&const DeepCollectionEquality().equals(other._orders, _orders)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.loadMoreFailure, loadMoreFailure) || other.loadMoreFailure == loadMoreFailure)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing)&&(identical(other.refreshFailure, refreshFailure) || other.refreshFailure == refreshFailure));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_orders),nextCursor,isLoadingMore,loadMoreFailure,isRefreshing,refreshFailure);

@override
String toString() {
  return 'OrderListState.loaded(orders: $orders, nextCursor: $nextCursor, isLoadingMore: $isLoadingMore, loadMoreFailure: $loadMoreFailure, isRefreshing: $isRefreshing, refreshFailure: $refreshFailure)';
}


}

/// @nodoc
abstract mixin class $OrderListLoadedCopyWith<$Res> implements $OrderListStateCopyWith<$Res> {
  factory $OrderListLoadedCopyWith(OrderListLoaded value, $Res Function(OrderListLoaded) _then) = _$OrderListLoadedCopyWithImpl;
@useResult
$Res call({
 List<Order> orders, String? nextCursor, bool isLoadingMore, Failure? loadMoreFailure, bool isRefreshing, Failure? refreshFailure
});


$FailureCopyWith<$Res>? get loadMoreFailure;$FailureCopyWith<$Res>? get refreshFailure;

}
/// @nodoc
class _$OrderListLoadedCopyWithImpl<$Res>
    implements $OrderListLoadedCopyWith<$Res> {
  _$OrderListLoadedCopyWithImpl(this._self, this._then);

  final OrderListLoaded _self;
  final $Res Function(OrderListLoaded) _then;

/// Create a copy of OrderListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? orders = null,Object? nextCursor = freezed,Object? isLoadingMore = null,Object? loadMoreFailure = freezed,Object? isRefreshing = null,Object? refreshFailure = freezed,}) {
  return _then(OrderListLoaded(
orders: null == orders ? _self._orders : orders // ignore: cast_nullable_to_non_nullable
as List<Order>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,loadMoreFailure: freezed == loadMoreFailure ? _self.loadMoreFailure : loadMoreFailure // ignore: cast_nullable_to_non_nullable
as Failure?,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,refreshFailure: freezed == refreshFailure ? _self.refreshFailure : refreshFailure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of OrderListState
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
}/// Create a copy of OrderListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get refreshFailure {
    if (_self.refreshFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.refreshFailure!, (value) {
    return _then(_self.copyWith(refreshFailure: value));
  });
}
}

/// @nodoc


class OrderListError implements OrderListState {
  const OrderListError(this.failure);
  

 final  Failure failure;

/// Create a copy of OrderListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderListErrorCopyWith<OrderListError> get copyWith => _$OrderListErrorCopyWithImpl<OrderListError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderListError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,failure);

@override
String toString() {
  return 'OrderListState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $OrderListErrorCopyWith<$Res> implements $OrderListStateCopyWith<$Res> {
  factory $OrderListErrorCopyWith(OrderListError value, $Res Function(OrderListError) _then) = _$OrderListErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$OrderListErrorCopyWithImpl<$Res>
    implements $OrderListErrorCopyWith<$Res> {
  _$OrderListErrorCopyWithImpl(this._self, this._then);

  final OrderListError _self;
  final $Res Function(OrderListError) _then;

/// Create a copy of OrderListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(OrderListError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of OrderListState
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
