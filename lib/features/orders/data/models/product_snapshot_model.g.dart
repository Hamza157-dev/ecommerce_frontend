// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_snapshot_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductSnapshotModel _$ProductSnapshotModelFromJson(
  Map<String, dynamic> json,
) => ProductSnapshotModel(
  name: json['name'] as String,
  description: json['description'] as String?,
  image: (json['image'] as List<dynamic>).map((e) => e as String).toList(),
  category: json['category'] as String,
  brand: json['brand'] as String,
);

Map<String, dynamic> _$ProductSnapshotModelToJson(
  ProductSnapshotModel instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
  'image': instance.image,
  'category': instance.category,
  'brand': instance.brand,
};
