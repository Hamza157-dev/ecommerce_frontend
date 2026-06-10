// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderItemModel _$OrderItemModelFromJson(Map<String, dynamic> json) =>
    OrderItemModel(
      id: json['_id'] as String?,
      productId: json['productId'] as String,
      quantity: (json['quantity'] as num).toInt(),
      selectedSize: json['selectedSize'] as String?,
      selectedColor: json['selectedColor'] as String?,
      priceAtPurchase: (json['priceAtPurchase'] as num).toDouble(),
      productSnapshot: ProductSnapshotModel.fromJson(
        json['productSnapshot'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$OrderItemModelToJson(OrderItemModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'productId': instance.productId,
      'quantity': instance.quantity,
      'selectedSize': instance.selectedSize,
      'selectedColor': instance.selectedColor,
      'priceAtPurchase': instance.priceAtPurchase,
      'productSnapshot': instance.productSnapshot,
    };
