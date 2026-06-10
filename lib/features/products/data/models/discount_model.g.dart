// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'discount_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DiscountModel _$DiscountModelFromJson(Map<String, dynamic> json) =>
    DiscountModel(
      isActive: json['isActive'] as bool,
      discountPercentage: (json['discountPercentage'] as num).toDouble(),
      discountStartDate: json['discountStartDate'] == null
          ? null
          : DateTime.parse(json['discountStartDate'] as String),
      discountEndDate: json['discountEndDate'] == null
          ? null
          : DateTime.parse(json['discountEndDate'] as String),
    );

Map<String, dynamic> _$DiscountModelToJson(DiscountModel instance) =>
    <String, dynamic>{
      'isActive': instance.isActive,
      'discountPercentage': instance.discountPercentage,
      'discountStartDate': instance.discountStartDate?.toIso8601String(),
      'discountEndDate': instance.discountEndDate?.toIso8601String(),
    };
