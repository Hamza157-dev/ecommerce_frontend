// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkout_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CheckoutRequest _$CheckoutRequestFromJson(Map<String, dynamic> json) =>
    CheckoutRequest(
      shippingAddress: json['shippingAddress'] as String,
      paymentMethod: json['paymentMethod'] as String,
      shippingPrice: (json['shippingPrice'] as num?)?.toDouble(),
      tax: (json['tax'] as num?)?.toDouble(),
      orderNotes: json['orderNotes'] as String?,
    );

Map<String, dynamic> _$CheckoutRequestToJson(CheckoutRequest instance) =>
    <String, dynamic>{
      'shippingAddress': instance.shippingAddress,
      'paymentMethod': instance.paymentMethod,
      'shippingPrice': ?instance.shippingPrice,
      'tax': ?instance.tax,
      'orderNotes': ?instance.orderNotes,
    };
