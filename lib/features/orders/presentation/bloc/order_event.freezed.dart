// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrderEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OrderEvent()';
}


}

/// @nodoc
class $OrderEventCopyWith<$Res>  {
$OrderEventCopyWith(OrderEvent _, $Res Function(OrderEvent) __);
}


/// Adds pattern-matching-related methods to [OrderEvent].
extension OrderEventPatterns on OrderEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GetOrdersEvent value)?  getOrders,TResult Function( CancelOrderEvent value)?  cancelOrder,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GetOrdersEvent() when getOrders != null:
return getOrders(_that);case CancelOrderEvent() when cancelOrder != null:
return cancelOrder(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GetOrdersEvent value)  getOrders,required TResult Function( CancelOrderEvent value)  cancelOrder,}){
final _that = this;
switch (_that) {
case GetOrdersEvent():
return getOrders(_that);case CancelOrderEvent():
return cancelOrder(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GetOrdersEvent value)?  getOrders,TResult? Function( CancelOrderEvent value)?  cancelOrder,}){
final _that = this;
switch (_that) {
case GetOrdersEvent() when getOrders != null:
return getOrders(_that);case CancelOrderEvent() when cancelOrder != null:
return cancelOrder(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  getOrders,TResult Function( String orderId)?  cancelOrder,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GetOrdersEvent() when getOrders != null:
return getOrders();case CancelOrderEvent() when cancelOrder != null:
return cancelOrder(_that.orderId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  getOrders,required TResult Function( String orderId)  cancelOrder,}) {final _that = this;
switch (_that) {
case GetOrdersEvent():
return getOrders();case CancelOrderEvent():
return cancelOrder(_that.orderId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  getOrders,TResult? Function( String orderId)?  cancelOrder,}) {final _that = this;
switch (_that) {
case GetOrdersEvent() when getOrders != null:
return getOrders();case CancelOrderEvent() when cancelOrder != null:
return cancelOrder(_that.orderId);case _:
  return null;

}
}

}

/// @nodoc


class GetOrdersEvent implements OrderEvent {
  const GetOrdersEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetOrdersEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OrderEvent.getOrders()';
}


}




/// @nodoc


class CancelOrderEvent implements OrderEvent {
  const CancelOrderEvent({required this.orderId});
  

 final  String orderId;

/// Create a copy of OrderEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CancelOrderEventCopyWith<CancelOrderEvent> get copyWith => _$CancelOrderEventCopyWithImpl<CancelOrderEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CancelOrderEvent&&(identical(other.orderId, orderId) || other.orderId == orderId));
}


@override
int get hashCode => Object.hash(runtimeType,orderId);

@override
String toString() {
  return 'OrderEvent.cancelOrder(orderId: $orderId)';
}


}

/// @nodoc
abstract mixin class $CancelOrderEventCopyWith<$Res> implements $OrderEventCopyWith<$Res> {
  factory $CancelOrderEventCopyWith(CancelOrderEvent value, $Res Function(CancelOrderEvent) _then) = _$CancelOrderEventCopyWithImpl;
@useResult
$Res call({
 String orderId
});




}
/// @nodoc
class _$CancelOrderEventCopyWithImpl<$Res>
    implements $CancelOrderEventCopyWith<$Res> {
  _$CancelOrderEventCopyWithImpl(this._self, this._then);

  final CancelOrderEvent _self;
  final $Res Function(CancelOrderEvent) _then;

/// Create a copy of OrderEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? orderId = null,}) {
  return _then(CancelOrderEvent(
orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
