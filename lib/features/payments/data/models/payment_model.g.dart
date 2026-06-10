// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaymentModel _$PaymentModelFromJson(Map<String, dynamic> json) => PaymentModel(
  id: json['id'] as String,
  orderId: json['orderId'] as String,
  userId: json['userId'] as String,
  amount: (json['amount'] as num).toDouble(),
  currency: json['currency'] as String?,
  provider: json['provider'] as String,
  status: json['status'] as String,
  clientSecret: json['clientSecret'] as String,
  stripePaymentIntentId: json['stripePaymentIntentId'] as String?,
  stripeChargeId: json['stripeChargeId'] as String?,
  stripeRefundId: json['stripeRefundId'] as String?,
  metadata: json['metadata'] as Map<String, dynamic>?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$PaymentModelToJson(PaymentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'orderId': instance.orderId,
      'userId': instance.userId,
      'amount': instance.amount,
      'currency': instance.currency,
      'provider': instance.provider,
      'status': instance.status,
      'clientSecret': instance.clientSecret,
      'stripePaymentIntentId': instance.stripePaymentIntentId,
      'stripeChargeId': instance.stripeChargeId,
      'stripeRefundId': instance.stripeRefundId,
      'metadata': instance.metadata,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

CreatePaymentIntentResponse _$CreatePaymentIntentResponseFromJson(
  Map<String, dynamic> json,
) => CreatePaymentIntentResponse(
  paymentId: json['paymentId'] as String,
  clientSecret: json['clientSecret'] as String,
  amount: (json['amount'] as num).toDouble(),
  currency: json['currency'] as String?,
);

Map<String, dynamic> _$CreatePaymentIntentResponseToJson(
  CreatePaymentIntentResponse instance,
) => <String, dynamic>{
  'paymentId': instance.paymentId,
  'clientSecret': instance.clientSecret,
  'amount': instance.amount,
  'currency': instance.currency,
};

CreatePaymentIntentRequest _$CreatePaymentIntentRequestFromJson(
  Map<String, dynamic> json,
) => CreatePaymentIntentRequest(orderId: json['orderId'] as String);

Map<String, dynamic> _$CreatePaymentIntentRequestToJson(
  CreatePaymentIntentRequest instance,
) => <String, dynamic>{'orderId': instance.orderId};
