// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'provider_product_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProviderProductEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProviderProductEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProviderProductEvent()';
}


}

/// @nodoc
class $ProviderProductEventCopyWith<$Res>  {
$ProviderProductEventCopyWith(ProviderProductEvent _, $Res Function(ProviderProductEvent) __);
}


/// Adds pattern-matching-related methods to [ProviderProductEvent].
extension ProviderProductEventPatterns on ProviderProductEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadAllProducts value)?  loadAllProducts,TResult Function( LoadProductById value)?  loadProductById,TResult Function( CreateProduct value)?  createProduct,TResult Function( UpdateProduct value)?  updateProduct,TResult Function( DeleteProduct value)?  deleteProduct,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadAllProducts() when loadAllProducts != null:
return loadAllProducts(_that);case LoadProductById() when loadProductById != null:
return loadProductById(_that);case CreateProduct() when createProduct != null:
return createProduct(_that);case UpdateProduct() when updateProduct != null:
return updateProduct(_that);case DeleteProduct() when deleteProduct != null:
return deleteProduct(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadAllProducts value)  loadAllProducts,required TResult Function( LoadProductById value)  loadProductById,required TResult Function( CreateProduct value)  createProduct,required TResult Function( UpdateProduct value)  updateProduct,required TResult Function( DeleteProduct value)  deleteProduct,}){
final _that = this;
switch (_that) {
case LoadAllProducts():
return loadAllProducts(_that);case LoadProductById():
return loadProductById(_that);case CreateProduct():
return createProduct(_that);case UpdateProduct():
return updateProduct(_that);case DeleteProduct():
return deleteProduct(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadAllProducts value)?  loadAllProducts,TResult? Function( LoadProductById value)?  loadProductById,TResult? Function( CreateProduct value)?  createProduct,TResult? Function( UpdateProduct value)?  updateProduct,TResult? Function( DeleteProduct value)?  deleteProduct,}){
final _that = this;
switch (_that) {
case LoadAllProducts() when loadAllProducts != null:
return loadAllProducts(_that);case LoadProductById() when loadProductById != null:
return loadProductById(_that);case CreateProduct() when createProduct != null:
return createProduct(_that);case UpdateProduct() when updateProduct != null:
return updateProduct(_that);case DeleteProduct() when deleteProduct != null:
return deleteProduct(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadAllProducts,TResult Function( String id)?  loadProductById,TResult Function( CreateProductRequest request)?  createProduct,TResult Function( String id,  UpdateProductRequest request)?  updateProduct,TResult Function( String id)?  deleteProduct,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadAllProducts() when loadAllProducts != null:
return loadAllProducts();case LoadProductById() when loadProductById != null:
return loadProductById(_that.id);case CreateProduct() when createProduct != null:
return createProduct(_that.request);case UpdateProduct() when updateProduct != null:
return updateProduct(_that.id,_that.request);case DeleteProduct() when deleteProduct != null:
return deleteProduct(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadAllProducts,required TResult Function( String id)  loadProductById,required TResult Function( CreateProductRequest request)  createProduct,required TResult Function( String id,  UpdateProductRequest request)  updateProduct,required TResult Function( String id)  deleteProduct,}) {final _that = this;
switch (_that) {
case LoadAllProducts():
return loadAllProducts();case LoadProductById():
return loadProductById(_that.id);case CreateProduct():
return createProduct(_that.request);case UpdateProduct():
return updateProduct(_that.id,_that.request);case DeleteProduct():
return deleteProduct(_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadAllProducts,TResult? Function( String id)?  loadProductById,TResult? Function( CreateProductRequest request)?  createProduct,TResult? Function( String id,  UpdateProductRequest request)?  updateProduct,TResult? Function( String id)?  deleteProduct,}) {final _that = this;
switch (_that) {
case LoadAllProducts() when loadAllProducts != null:
return loadAllProducts();case LoadProductById() when loadProductById != null:
return loadProductById(_that.id);case CreateProduct() when createProduct != null:
return createProduct(_that.request);case UpdateProduct() when updateProduct != null:
return updateProduct(_that.id,_that.request);case DeleteProduct() when deleteProduct != null:
return deleteProduct(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class LoadAllProducts implements ProviderProductEvent {
  const LoadAllProducts();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadAllProducts);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProviderProductEvent.loadAllProducts()';
}


}




/// @nodoc


class LoadProductById implements ProviderProductEvent {
  const LoadProductById({required this.id});
  

 final  String id;

/// Create a copy of ProviderProductEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadProductByIdCopyWith<LoadProductById> get copyWith => _$LoadProductByIdCopyWithImpl<LoadProductById>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadProductById&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'ProviderProductEvent.loadProductById(id: $id)';
}


}

/// @nodoc
abstract mixin class $LoadProductByIdCopyWith<$Res> implements $ProviderProductEventCopyWith<$Res> {
  factory $LoadProductByIdCopyWith(LoadProductById value, $Res Function(LoadProductById) _then) = _$LoadProductByIdCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$LoadProductByIdCopyWithImpl<$Res>
    implements $LoadProductByIdCopyWith<$Res> {
  _$LoadProductByIdCopyWithImpl(this._self, this._then);

  final LoadProductById _self;
  final $Res Function(LoadProductById) _then;

/// Create a copy of ProviderProductEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(LoadProductById(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CreateProduct implements ProviderProductEvent {
  const CreateProduct({required this.request});
  

 final  CreateProductRequest request;

/// Create a copy of ProviderProductEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateProductCopyWith<CreateProduct> get copyWith => _$CreateProductCopyWithImpl<CreateProduct>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateProduct&&(identical(other.request, request) || other.request == request));
}


@override
int get hashCode => Object.hash(runtimeType,request);

@override
String toString() {
  return 'ProviderProductEvent.createProduct(request: $request)';
}


}

/// @nodoc
abstract mixin class $CreateProductCopyWith<$Res> implements $ProviderProductEventCopyWith<$Res> {
  factory $CreateProductCopyWith(CreateProduct value, $Res Function(CreateProduct) _then) = _$CreateProductCopyWithImpl;
@useResult
$Res call({
 CreateProductRequest request
});




}
/// @nodoc
class _$CreateProductCopyWithImpl<$Res>
    implements $CreateProductCopyWith<$Res> {
  _$CreateProductCopyWithImpl(this._self, this._then);

  final CreateProduct _self;
  final $Res Function(CreateProduct) _then;

/// Create a copy of ProviderProductEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? request = null,}) {
  return _then(CreateProduct(
request: null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as CreateProductRequest,
  ));
}


}

/// @nodoc


class UpdateProduct implements ProviderProductEvent {
  const UpdateProduct({required this.id, required this.request});
  

 final  String id;
 final  UpdateProductRequest request;

/// Create a copy of ProviderProductEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateProductCopyWith<UpdateProduct> get copyWith => _$UpdateProductCopyWithImpl<UpdateProduct>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateProduct&&(identical(other.id, id) || other.id == id)&&(identical(other.request, request) || other.request == request));
}


@override
int get hashCode => Object.hash(runtimeType,id,request);

@override
String toString() {
  return 'ProviderProductEvent.updateProduct(id: $id, request: $request)';
}


}

/// @nodoc
abstract mixin class $UpdateProductCopyWith<$Res> implements $ProviderProductEventCopyWith<$Res> {
  factory $UpdateProductCopyWith(UpdateProduct value, $Res Function(UpdateProduct) _then) = _$UpdateProductCopyWithImpl;
@useResult
$Res call({
 String id, UpdateProductRequest request
});




}
/// @nodoc
class _$UpdateProductCopyWithImpl<$Res>
    implements $UpdateProductCopyWith<$Res> {
  _$UpdateProductCopyWithImpl(this._self, this._then);

  final UpdateProduct _self;
  final $Res Function(UpdateProduct) _then;

/// Create a copy of ProviderProductEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? request = null,}) {
  return _then(UpdateProduct(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,request: null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as UpdateProductRequest,
  ));
}


}

/// @nodoc


class DeleteProduct implements ProviderProductEvent {
  const DeleteProduct({required this.id});
  

 final  String id;

/// Create a copy of ProviderProductEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteProductCopyWith<DeleteProduct> get copyWith => _$DeleteProductCopyWithImpl<DeleteProduct>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteProduct&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'ProviderProductEvent.deleteProduct(id: $id)';
}


}

/// @nodoc
abstract mixin class $DeleteProductCopyWith<$Res> implements $ProviderProductEventCopyWith<$Res> {
  factory $DeleteProductCopyWith(DeleteProduct value, $Res Function(DeleteProduct) _then) = _$DeleteProductCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$DeleteProductCopyWithImpl<$Res>
    implements $DeleteProductCopyWith<$Res> {
  _$DeleteProductCopyWithImpl(this._self, this._then);

  final DeleteProduct _self;
  final $Res Function(DeleteProduct) _then;

/// Create a copy of ProviderProductEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(DeleteProduct(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
