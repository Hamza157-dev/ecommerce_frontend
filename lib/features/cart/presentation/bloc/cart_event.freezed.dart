// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cart_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CartEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CartEvent()';
}


}

/// @nodoc
class $CartEventCopyWith<$Res>  {
$CartEventCopyWith(CartEvent _, $Res Function(CartEvent) __);
}


/// Adds pattern-matching-related methods to [CartEvent].
extension CartEventPatterns on CartEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GetCartEvent value)?  getCart,TResult Function( AddToCartEvent value)?  addToCart,TResult Function( UpdateCartItemEvent value)?  updateCartItem,TResult Function( RemoveFromCartEvent value)?  removeFromCart,TResult Function( CheckoutEvent value)?  checkout,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GetCartEvent() when getCart != null:
return getCart(_that);case AddToCartEvent() when addToCart != null:
return addToCart(_that);case UpdateCartItemEvent() when updateCartItem != null:
return updateCartItem(_that);case RemoveFromCartEvent() when removeFromCart != null:
return removeFromCart(_that);case CheckoutEvent() when checkout != null:
return checkout(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GetCartEvent value)  getCart,required TResult Function( AddToCartEvent value)  addToCart,required TResult Function( UpdateCartItemEvent value)  updateCartItem,required TResult Function( RemoveFromCartEvent value)  removeFromCart,required TResult Function( CheckoutEvent value)  checkout,}){
final _that = this;
switch (_that) {
case GetCartEvent():
return getCart(_that);case AddToCartEvent():
return addToCart(_that);case UpdateCartItemEvent():
return updateCartItem(_that);case RemoveFromCartEvent():
return removeFromCart(_that);case CheckoutEvent():
return checkout(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GetCartEvent value)?  getCart,TResult? Function( AddToCartEvent value)?  addToCart,TResult? Function( UpdateCartItemEvent value)?  updateCartItem,TResult? Function( RemoveFromCartEvent value)?  removeFromCart,TResult? Function( CheckoutEvent value)?  checkout,}){
final _that = this;
switch (_that) {
case GetCartEvent() when getCart != null:
return getCart(_that);case AddToCartEvent() when addToCart != null:
return addToCart(_that);case UpdateCartItemEvent() when updateCartItem != null:
return updateCartItem(_that);case RemoveFromCartEvent() when removeFromCart != null:
return removeFromCart(_that);case CheckoutEvent() when checkout != null:
return checkout(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  getCart,TResult Function( String productId,  int quantity,  String? selectedSize,  String? selectedColor)?  addToCart,TResult Function( String productId,  int quantity)?  updateCartItem,TResult Function( String productId)?  removeFromCart,TResult Function( CheckoutRequest request)?  checkout,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GetCartEvent() when getCart != null:
return getCart();case AddToCartEvent() when addToCart != null:
return addToCart(_that.productId,_that.quantity,_that.selectedSize,_that.selectedColor);case UpdateCartItemEvent() when updateCartItem != null:
return updateCartItem(_that.productId,_that.quantity);case RemoveFromCartEvent() when removeFromCart != null:
return removeFromCart(_that.productId);case CheckoutEvent() when checkout != null:
return checkout(_that.request);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  getCart,required TResult Function( String productId,  int quantity,  String? selectedSize,  String? selectedColor)  addToCart,required TResult Function( String productId,  int quantity)  updateCartItem,required TResult Function( String productId)  removeFromCart,required TResult Function( CheckoutRequest request)  checkout,}) {final _that = this;
switch (_that) {
case GetCartEvent():
return getCart();case AddToCartEvent():
return addToCart(_that.productId,_that.quantity,_that.selectedSize,_that.selectedColor);case UpdateCartItemEvent():
return updateCartItem(_that.productId,_that.quantity);case RemoveFromCartEvent():
return removeFromCart(_that.productId);case CheckoutEvent():
return checkout(_that.request);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  getCart,TResult? Function( String productId,  int quantity,  String? selectedSize,  String? selectedColor)?  addToCart,TResult? Function( String productId,  int quantity)?  updateCartItem,TResult? Function( String productId)?  removeFromCart,TResult? Function( CheckoutRequest request)?  checkout,}) {final _that = this;
switch (_that) {
case GetCartEvent() when getCart != null:
return getCart();case AddToCartEvent() when addToCart != null:
return addToCart(_that.productId,_that.quantity,_that.selectedSize,_that.selectedColor);case UpdateCartItemEvent() when updateCartItem != null:
return updateCartItem(_that.productId,_that.quantity);case RemoveFromCartEvent() when removeFromCart != null:
return removeFromCart(_that.productId);case CheckoutEvent() when checkout != null:
return checkout(_that.request);case _:
  return null;

}
}

}

/// @nodoc


class GetCartEvent implements CartEvent {
  const GetCartEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetCartEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CartEvent.getCart()';
}


}




/// @nodoc


class AddToCartEvent implements CartEvent {
  const AddToCartEvent({required this.productId, required this.quantity, this.selectedSize, this.selectedColor});
  

 final  String productId;
 final  int quantity;
 final  String? selectedSize;
 final  String? selectedColor;

/// Create a copy of CartEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddToCartEventCopyWith<AddToCartEvent> get copyWith => _$AddToCartEventCopyWithImpl<AddToCartEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddToCartEvent&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.selectedSize, selectedSize) || other.selectedSize == selectedSize)&&(identical(other.selectedColor, selectedColor) || other.selectedColor == selectedColor));
}


@override
int get hashCode => Object.hash(runtimeType,productId,quantity,selectedSize,selectedColor);

@override
String toString() {
  return 'CartEvent.addToCart(productId: $productId, quantity: $quantity, selectedSize: $selectedSize, selectedColor: $selectedColor)';
}


}

/// @nodoc
abstract mixin class $AddToCartEventCopyWith<$Res> implements $CartEventCopyWith<$Res> {
  factory $AddToCartEventCopyWith(AddToCartEvent value, $Res Function(AddToCartEvent) _then) = _$AddToCartEventCopyWithImpl;
@useResult
$Res call({
 String productId, int quantity, String? selectedSize, String? selectedColor
});




}
/// @nodoc
class _$AddToCartEventCopyWithImpl<$Res>
    implements $AddToCartEventCopyWith<$Res> {
  _$AddToCartEventCopyWithImpl(this._self, this._then);

  final AddToCartEvent _self;
  final $Res Function(AddToCartEvent) _then;

/// Create a copy of CartEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? quantity = null,Object? selectedSize = freezed,Object? selectedColor = freezed,}) {
  return _then(AddToCartEvent(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,selectedSize: freezed == selectedSize ? _self.selectedSize : selectedSize // ignore: cast_nullable_to_non_nullable
as String?,selectedColor: freezed == selectedColor ? _self.selectedColor : selectedColor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class UpdateCartItemEvent implements CartEvent {
  const UpdateCartItemEvent({required this.productId, required this.quantity});
  

 final  String productId;
 final  int quantity;

/// Create a copy of CartEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateCartItemEventCopyWith<UpdateCartItemEvent> get copyWith => _$UpdateCartItemEventCopyWithImpl<UpdateCartItemEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateCartItemEvent&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}


@override
int get hashCode => Object.hash(runtimeType,productId,quantity);

@override
String toString() {
  return 'CartEvent.updateCartItem(productId: $productId, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class $UpdateCartItemEventCopyWith<$Res> implements $CartEventCopyWith<$Res> {
  factory $UpdateCartItemEventCopyWith(UpdateCartItemEvent value, $Res Function(UpdateCartItemEvent) _then) = _$UpdateCartItemEventCopyWithImpl;
@useResult
$Res call({
 String productId, int quantity
});




}
/// @nodoc
class _$UpdateCartItemEventCopyWithImpl<$Res>
    implements $UpdateCartItemEventCopyWith<$Res> {
  _$UpdateCartItemEventCopyWithImpl(this._self, this._then);

  final UpdateCartItemEvent _self;
  final $Res Function(UpdateCartItemEvent) _then;

/// Create a copy of CartEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? quantity = null,}) {
  return _then(UpdateCartItemEvent(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class RemoveFromCartEvent implements CartEvent {
  const RemoveFromCartEvent({required this.productId});
  

 final  String productId;

/// Create a copy of CartEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RemoveFromCartEventCopyWith<RemoveFromCartEvent> get copyWith => _$RemoveFromCartEventCopyWithImpl<RemoveFromCartEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveFromCartEvent&&(identical(other.productId, productId) || other.productId == productId));
}


@override
int get hashCode => Object.hash(runtimeType,productId);

@override
String toString() {
  return 'CartEvent.removeFromCart(productId: $productId)';
}


}

/// @nodoc
abstract mixin class $RemoveFromCartEventCopyWith<$Res> implements $CartEventCopyWith<$Res> {
  factory $RemoveFromCartEventCopyWith(RemoveFromCartEvent value, $Res Function(RemoveFromCartEvent) _then) = _$RemoveFromCartEventCopyWithImpl;
@useResult
$Res call({
 String productId
});




}
/// @nodoc
class _$RemoveFromCartEventCopyWithImpl<$Res>
    implements $RemoveFromCartEventCopyWith<$Res> {
  _$RemoveFromCartEventCopyWithImpl(this._self, this._then);

  final RemoveFromCartEvent _self;
  final $Res Function(RemoveFromCartEvent) _then;

/// Create a copy of CartEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? productId = null,}) {
  return _then(RemoveFromCartEvent(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CheckoutEvent implements CartEvent {
  const CheckoutEvent({required this.request});
  

 final  CheckoutRequest request;

/// Create a copy of CartEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutEventCopyWith<CheckoutEvent> get copyWith => _$CheckoutEventCopyWithImpl<CheckoutEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutEvent&&(identical(other.request, request) || other.request == request));
}


@override
int get hashCode => Object.hash(runtimeType,request);

@override
String toString() {
  return 'CartEvent.checkout(request: $request)';
}


}

/// @nodoc
abstract mixin class $CheckoutEventCopyWith<$Res> implements $CartEventCopyWith<$Res> {
  factory $CheckoutEventCopyWith(CheckoutEvent value, $Res Function(CheckoutEvent) _then) = _$CheckoutEventCopyWithImpl;
@useResult
$Res call({
 CheckoutRequest request
});




}
/// @nodoc
class _$CheckoutEventCopyWithImpl<$Res>
    implements $CheckoutEventCopyWith<$Res> {
  _$CheckoutEventCopyWithImpl(this._self, this._then);

  final CheckoutEvent _self;
  final $Res Function(CheckoutEvent) _then;

/// Create a copy of CartEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? request = null,}) {
  return _then(CheckoutEvent(
request: null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as CheckoutRequest,
  ));
}


}

// dart format on
