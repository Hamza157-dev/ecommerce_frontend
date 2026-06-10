// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderModel _$OrderModelFromJson(Map<String, dynamic> json) => OrderModel(
  id: json['id'] as String,
  userId: json['userId'] as String,
  items: (json['items'] as List<dynamic>)
      .map((e) => OrderItemModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  status: json['status'] as String,
  paymentMethod: json['paymentMethod'] as String,
  shippingAddress: json['shippingAddress'] as String,
  shippingPrice: (json['shippingPrice'] as num).toDouble(),
  tax: (json['tax'] as num).toDouble(),
  discount: (json['discount'] as num).toDouble(),
  totalPrice: (json['totalPrice'] as num).toDouble(),
  finalTotal: (json['finalTotal'] as num).toDouble(),
  trackingNumber: json['trackingNumber'] as String?,
  orderNotes: json['orderNotes'] as String?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$OrderModelToJson(OrderModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'items': instance.items,
      'status': instance.status,
      'paymentMethod': instance.paymentMethod,
      'shippingAddress': instance.shippingAddress,
      'shippingPrice': instance.shippingPrice,
      'tax': instance.tax,
      'discount': instance.discount,
      'totalPrice': instance.totalPrice,
      'finalTotal': instance.finalTotal,
      'trackingNumber': instance.trackingNumber,
      'orderNotes': instance.orderNotes,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
