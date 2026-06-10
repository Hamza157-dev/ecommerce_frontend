// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'provider_order_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProviderOrderEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProviderOrderEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProviderOrderEvent()';
}


}

/// @nodoc
class $ProviderOrderEventCopyWith<$Res>  {
$ProviderOrderEventCopyWith(ProviderOrderEvent _, $Res Function(ProviderOrderEvent) __);
}


/// Adds pattern-matching-related methods to [ProviderOrderEvent].
extension ProviderOrderEventPatterns on ProviderOrderEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadMyOrders value)?  loadMyOrders,TResult Function( LoadOrderById value)?  loadOrderById,TResult Function( UpdateOrderStatus value)?  updateOrderStatus,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadMyOrders() when loadMyOrders != null:
return loadMyOrders(_that);case LoadOrderById() when loadOrderById != null:
return loadOrderById(_that);case UpdateOrderStatus() when updateOrderStatus != null:
return updateOrderStatus(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadMyOrders value)  loadMyOrders,required TResult Function( LoadOrderById value)  loadOrderById,required TResult Function( UpdateOrderStatus value)  updateOrderStatus,}){
final _that = this;
switch (_that) {
case LoadMyOrders():
return loadMyOrders(_that);case LoadOrderById():
return loadOrderById(_that);case UpdateOrderStatus():
return updateOrderStatus(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadMyOrders value)?  loadMyOrders,TResult? Function( LoadOrderById value)?  loadOrderById,TResult? Function( UpdateOrderStatus value)?  updateOrderStatus,}){
final _that = this;
switch (_that) {
case LoadMyOrders() when loadMyOrders != null:
return loadMyOrders(_that);case LoadOrderById() when loadOrderById != null:
return loadOrderById(_that);case UpdateOrderStatus() when updateOrderStatus != null:
return updateOrderStatus(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadMyOrders,TResult Function( String id)?  loadOrderById,TResult Function( String id,  UpdateOrderStatusRequest request)?  updateOrderStatus,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadMyOrders() when loadMyOrders != null:
return loadMyOrders();case LoadOrderById() when loadOrderById != null:
return loadOrderById(_that.id);case UpdateOrderStatus() when updateOrderStatus != null:
return updateOrderStatus(_that.id,_that.request);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadMyOrders,required TResult Function( String id)  loadOrderById,required TResult Function( String id,  UpdateOrderStatusRequest request)  updateOrderStatus,}) {final _that = this;
switch (_that) {
case LoadMyOrders():
return loadMyOrders();case LoadOrderById():
return loadOrderById(_that.id);case UpdateOrderStatus():
return updateOrderStatus(_that.id,_that.request);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadMyOrders,TResult? Function( String id)?  loadOrderById,TResult? Function( String id,  UpdateOrderStatusRequest request)?  updateOrderStatus,}) {final _that = this;
switch (_that) {
case LoadMyOrders() when loadMyOrders != null:
return loadMyOrders();case LoadOrderById() when loadOrderById != null:
return loadOrderById(_that.id);case UpdateOrderStatus() when updateOrderStatus != null:
return updateOrderStatus(_that.id,_that.request);case _:
  return null;

}
}

}

/// @nodoc


class LoadMyOrders implements ProviderOrderEvent {
  const LoadMyOrders();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadMyOrders);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProviderOrderEvent.loadMyOrders()';
}


}




/// @nodoc


class LoadOrderById implements ProviderOrderEvent {
  const LoadOrderById({required this.id});
  

 final  String id;

/// Create a copy of ProviderOrderEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadOrderByIdCopyWith<LoadOrderById> get copyWith => _$LoadOrderByIdCopyWithImpl<LoadOrderById>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadOrderById&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'ProviderOrderEvent.loadOrderById(id: $id)';
}


}

/// @nodoc
abstract mixin class $LoadOrderByIdCopyWith<$Res> implements $ProviderOrderEventCopyWith<$Res> {
  factory $LoadOrderByIdCopyWith(LoadOrderById value, $Res Function(LoadOrderById) _then) = _$LoadOrderByIdCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$LoadOrderByIdCopyWithImpl<$Res>
    implements $LoadOrderByIdCopyWith<$Res> {
  _$LoadOrderByIdCopyWithImpl(this._self, this._then);

  final LoadOrderById _self;
  final $Res Function(LoadOrderById) _then;

/// Create a copy of ProviderOrderEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(LoadOrderById(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UpdateOrderStatus implements ProviderOrderEvent {
  const UpdateOrderStatus({required this.id, required this.request});
  

 final  String id;
 final  UpdateOrderStatusRequest request;

/// Create a copy of ProviderOrderEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateOrderStatusCopyWith<UpdateOrderStatus> get copyWith => _$UpdateOrderStatusCopyWithImpl<UpdateOrderStatus>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateOrderStatus&&(identical(other.id, id) || other.id == id)&&(identical(other.request, request) || other.request == request));
}


@override
int get hashCode => Object.hash(runtimeType,id,request);

@override
String toString() {
  return 'ProviderOrderEvent.updateOrderStatus(id: $id, request: $request)';
}


}

/// @nodoc
abstract mixin class $UpdateOrderStatusCopyWith<$Res> implements $ProviderOrderEventCopyWith<$Res> {
  factory $UpdateOrderStatusCopyWith(UpdateOrderStatus value, $Res Function(UpdateOrderStatus) _then) = _$UpdateOrderStatusCopyWithImpl;
@useResult
$Res call({
 String id, UpdateOrderStatusRequest request
});




}
/// @nodoc
class _$UpdateOrderStatusCopyWithImpl<$Res>
    implements $UpdateOrderStatusCopyWith<$Res> {
  _$UpdateOrderStatusCopyWithImpl(this._self, this._then);

  final UpdateOrderStatus _self;
  final $Res Function(UpdateOrderStatus) _then;

/// Create a copy of ProviderOrderEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? request = null,}) {
  return _then(UpdateOrderStatus(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,request: null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as UpdateOrderStatusRequest,
  ));
}


}

// dart format on
