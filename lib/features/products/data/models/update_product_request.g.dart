// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_product_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateProductRequest _$UpdateProductRequestFromJson(
  Map<String, dynamic> json,
) => UpdateProductRequest(
  name: json['name'] as String?,
  price: (json['price'] as num?)?.toDouble(),
  color: json['color'] as String?,
  size: (json['size'] as List<dynamic>?)?.map((e) => e as String).toList(),
  description: json['description'] as String?,
  image: (json['image'] as List<dynamic>?)?.map((e) => e as String).toList(),
  stock: (json['stock'] as num?)?.toInt(),
  brand: json['brand'] as String?,
  category: json['category'] as String?,
  discount: json['discount'] == null
      ? null
      : DiscountModel.fromJson(json['discount'] as Map<String, dynamic>),
  isActive: json['isActive'] as bool?,
);

Map<String, dynamic> _$UpdateProductRequestToJson(
  UpdateProductRequest instance,
) => <String, dynamic>{
  'name': ?instance.name,
  'price': ?instance.price,
  'color': ?instance.color,
  'size': ?instance.size,
  'description': ?instance.description,
  'image': ?instance.image,
  'stock': ?instance.stock,
  'brand': ?instance.brand,
  'category': ?instance.category,
  'discount': ?instance.discount,
  'isActive': ?instance.isActive,
};
