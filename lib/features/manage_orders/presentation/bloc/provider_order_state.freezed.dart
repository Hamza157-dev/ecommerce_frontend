// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'provider_order_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProviderOrderState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProviderOrderState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProviderOrderState()';
}


}

/// @nodoc
class $ProviderOrderStateCopyWith<$Res>  {
$ProviderOrderStateCopyWith(ProviderOrderState _, $Res Function(ProviderOrderState) __);
}


/// Adds pattern-matching-related methods to [ProviderOrderState].
extension ProviderOrderStatePatterns on ProviderOrderState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OrderInitial value)?  initial,TResult Function( OrderLoading value)?  loading,TResult Function( OrdersLoaded value)?  ordersLoaded,TResult Function( OrderLoaded value)?  orderLoaded,TResult Function( OrderUpdated value)?  orderUpdated,TResult Function( OrderError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OrderInitial() when initial != null:
return initial(_that);case OrderLoading() when loading != null:
return loading(_that);case OrdersLoaded() when ordersLoaded != null:
return ordersLoaded(_that);case OrderLoaded() when orderLoaded != null:
return orderLoaded(_that);case OrderUpdated() when orderUpdated != null:
return orderUpdated(_that);case OrderError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OrderInitial value)  initial,required TResult Function( OrderLoading value)  loading,required TResult Function( OrdersLoaded value)  ordersLoaded,required TResult Function( OrderLoaded value)  orderLoaded,required TResult Function( OrderUpdated value)  orderUpdated,required TResult Function( OrderError value)  error,}){
final _that = this;
switch (_that) {
case OrderInitial():
return initial(_that);case OrderLoading():
return loading(_that);case OrdersLoaded():
return ordersLoaded(_that);case OrderLoaded():
return orderLoaded(_that);case OrderUpdated():
return orderUpdated(_that);case OrderError():
return error(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OrderInitial value)?  initial,TResult? Function( OrderLoading value)?  loading,TResult? Function( OrdersLoaded value)?  ordersLoaded,TResult? Function( OrderLoaded value)?  orderLoaded,TResult? Function( OrderUpdated value)?  orderUpdated,TResult? Function( OrderError value)?  error,}){
final _that = this;
switch (_that) {
case OrderInitial() when initial != null:
return initial(_that);case OrderLoading() when loading != null:
return loading(_that);case OrdersLoaded() when ordersLoaded != null:
return ordersLoaded(_that);case OrderLoaded() when orderLoaded != null:
return orderLoaded(_that);case OrderUpdated() when orderUpdated != null:
return orderUpdated(_that);case OrderError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<OrderEntity> orders)?  ordersLoaded,TResult Function( OrderEntity order)?  orderLoaded,TResult Function( OrderEntity order)?  orderUpdated,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OrderInitial() when initial != null:
return initial();case OrderLoading() when loading != null:
return loading();case OrdersLoaded() when ordersLoaded != null:
return ordersLoaded(_that.orders);case OrderLoaded() when orderLoaded != null:
return orderLoaded(_that.order);case OrderUpdated() when orderUpdated != null:
return orderUpdated(_that.order);case OrderError() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<OrderEntity> orders)  ordersLoaded,required TResult Function( OrderEntity order)  orderLoaded,required TResult Function( OrderEntity order)  orderUpdated,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case OrderInitial():
return initial();case OrderLoading():
return loading();case OrdersLoaded():
return ordersLoaded(_that.orders);case OrderLoaded():
return orderLoaded(_that.order);case OrderUpdated():
return orderUpdated(_that.order);case OrderError():
return error(_that.message);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<OrderEntity> orders)?  ordersLoaded,TResult? Function( OrderEntity order)?  orderLoaded,TResult? Function( OrderEntity order)?  orderUpdated,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case OrderInitial() when initial != null:
return initial();case OrderLoading() when loading != null:
return loading();case OrdersLoaded() when ordersLoaded != null:
return ordersLoaded(_that.orders);case OrderLoaded() when orderLoaded != null:
return orderLoaded(_that.order);case OrderUpdated() when orderUpdated != null:
return orderUpdated(_that.order);case OrderError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class OrderInitial implements ProviderOrderState {
  const OrderInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProviderOrderState.initial()';
}


}




/// @nodoc


class OrderLoading implements ProviderOrderState {
  const OrderLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProviderOrderState.loading()';
}


}




/// @nodoc


class OrdersLoaded implements ProviderOrderState {
  const OrdersLoaded({required final  List<OrderEntity> orders}): _orders = orders;
  

 final  List<OrderEntity> _orders;
 List<OrderEntity> get orders {
  if (_orders is EqualUnmodifiableListView) return _orders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_orders);
}


/// Create a copy of ProviderOrderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrdersLoadedCopyWith<OrdersLoaded> get copyWith => _$OrdersLoadedCopyWithImpl<OrdersLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrdersLoaded&&const DeepCollectionEquality().equals(other._orders, _orders));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_orders));

@override
String toString() {
  return 'ProviderOrderState.ordersLoaded(orders: $orders)';
}


}

/// @nodoc
abstract mixin class $OrdersLoadedCopyWith<$Res> implements $ProviderOrderStateCopyWith<$Res> {
  factory $OrdersLoadedCopyWith(OrdersLoaded value, $Res Function(OrdersLoaded) _then) = _$OrdersLoadedCopyWithImpl;
@useResult
$Res call({
 List<OrderEntity> orders
});




}
/// @nodoc
class _$OrdersLoadedCopyWithImpl<$Res>
    implements $OrdersLoadedCopyWith<$Res> {
  _$OrdersLoadedCopyWithImpl(this._self, this._then);

  final OrdersLoaded _self;
  final $Res Function(OrdersLoaded) _then;

/// Create a copy of ProviderOrderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? orders = null,}) {
  return _then(OrdersLoaded(
orders: null == orders ? _self._orders : orders // ignore: cast_nullable_to_non_nullable
as List<OrderEntity>,
  ));
}


}

/// @nodoc


class OrderLoaded implements ProviderOrderState {
  const OrderLoaded({required this.order});
  

 final  OrderEntity order;

/// Create a copy of ProviderOrderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderLoadedCopyWith<OrderLoaded> get copyWith => _$OrderLoadedCopyWithImpl<OrderLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderLoaded&&(identical(other.order, order) || other.order == order));
}


@override
int get hashCode => Object.hash(runtimeType,order);

@override
String toString() {
  return 'ProviderOrderState.orderLoaded(order: $order)';
}


}

/// @nodoc
abstract mixin class $OrderLoadedCopyWith<$Res> implements $ProviderOrderStateCopyWith<$Res> {
  factory $OrderLoadedCopyWith(OrderLoaded value, $Res Function(OrderLoaded) _then) = _$OrderLoadedCopyWithImpl;
@useResult
$Res call({
 OrderEntity order
});




}
/// @nodoc
class _$OrderLoadedCopyWithImpl<$Res>
    implements $OrderLoadedCopyWith<$Res> {
  _$OrderLoadedCopyWithImpl(this._self, this._then);

  final OrderLoaded _self;
  final $Res Function(OrderLoaded) _then;

/// Create a copy of ProviderOrderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? order = null,}) {
  return _then(OrderLoaded(
order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as OrderEntity,
  ));
}


}

/// @nodoc


class OrderUpdated implements ProviderOrderState {
  const OrderUpdated({required this.order});
  

 final  OrderEntity order;

/// Create a copy of ProviderOrderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderUpdatedCopyWith<OrderUpdated> get copyWith => _$OrderUpdatedCopyWithImpl<OrderUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderUpdated&&(identical(other.order, order) || other.order == order));
}


@override
int get hashCode => Object.hash(runtimeType,order);

@override
String toString() {
  return 'ProviderOrderState.orderUpdated(order: $order)';
}


}

/// @nodoc
abstract mixin class $OrderUpdatedCopyWith<$Res> implements $ProviderOrderStateCopyWith<$Res> {
  factory $OrderUpdatedCopyWith(OrderUpdated value, $Res Function(OrderUpdated) _then) = _$OrderUpdatedCopyWithImpl;
@useResult
$Res call({
 OrderEntity order
});




}
/// @nodoc
class _$OrderUpdatedCopyWithImpl<$Res>
    implements $OrderUpdatedCopyWith<$Res> {
  _$OrderUpdatedCopyWithImpl(this._self, this._then);

  final OrderUpdated _self;
  final $Res Function(OrderUpdated) _then;

/// Create a copy of ProviderOrderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? order = null,}) {
  return _then(OrderUpdated(
order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as OrderEntity,
  ));
}


}

/// @nodoc


class OrderError implements ProviderOrderState {
  const OrderError({required this.message});
  

 final  String message;

/// Create a copy of ProviderOrderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderErrorCopyWith<OrderError> get copyWith => _$OrderErrorCopyWithImpl<OrderError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ProviderOrderState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $OrderErrorCopyWith<$Res> implements $ProviderOrderStateCopyWith<$Res> {
  factory $OrderErrorCopyWith(OrderError value, $Res Function(OrderError) _then) = _$OrderErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$OrderErrorCopyWithImpl<$Res>
    implements $OrderErrorCopyWith<$Res> {
  _$OrderErrorCopyWithImpl(this._self, this._then);

  final OrderError _self;
  final $Res Function(OrderError) _then;

/// Create a copy of ProviderOrderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(OrderError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
