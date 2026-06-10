// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_item_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderItemRequest _$OrderItemRequestFromJson(Map<String, dynamic> json) =>
    OrderItemRequest(
      productId: json['productId'] as String,
      quantity: (json['quantity'] as num).toInt(),
      selectedSize: json['selectedSize'] as String?,
      selectedColor: json['selectedColor'] as String?,
      priceAtPurchase: (json['priceAtPurchase'] as num).toDouble(),
      productSnapshot: ProductSnapshotModel.fromJson(
        json['productSnapshot'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$OrderItemRequestToJson(OrderItemRequest instance) =>
    <String, dynamic>{
      'productId': instance.productId,
      'quantity': instance.quantity,
      'selectedSize': instance.selectedSize,
      'selectedColor': instance.selectedColor,
      'priceAtPurchase': instance.priceAtPurchase,
      'productSnapshot': instance.productSnapshot,
    };
