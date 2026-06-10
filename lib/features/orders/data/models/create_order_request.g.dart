// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_order_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateOrderRequest _$CreateOrderRequestFromJson(Map<String, dynamic> json) =>
    CreateOrderRequest(
      items: (json['items'] as List<dynamic>)
          .map((e) => OrderItemRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
      paymentMethod: json['paymentMethod'] as String,
      shippingAddress: json['shippingAddress'] as String,
      shippingPrice: (json['shippingPrice'] as num).toDouble(),
      tax: (json['tax'] as num).toDouble(),
      discount: (json['discount'] as num).toDouble(),
      totalPrice: (json['totalPrice'] as num).toDouble(),
      finalTotal: (json['finalTotal'] as num).toDouble(),
      orderNotes: json['orderNotes'] as String?,
    );

Map<String, dynamic> _$CreateOrderRequestToJson(CreateOrderRequest instance) =>
    <String, dynamic>{
      'items': instance.items,
      'paymentMethod': instance.paymentMethod,
      'shippingAddress': instance.shippingAddress,
      'shippingPrice': instance.shippingPrice,
      'tax': instance.tax,
      'discount': instance.discount,
      'totalPrice': instance.totalPrice,
      'finalTotal': instance.finalTotal,
      'orderNotes': instance.orderNotes,
    };
