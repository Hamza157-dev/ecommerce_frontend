import 'package:json_annotation/json_annotation.dart';

part 'payment_model.g.dart';

@JsonSerializable()
class PaymentModel {
  final String id;
  final String orderId;
  final String userId;
  final double amount;
  final String? currency;
  final String provider;
  final String status;
  final String clientSecret;
  final String? stripePaymentIntentId;
  final String? stripeChargeId;
  final String? stripeRefundId;
  final Map<String, dynamic>? metadata;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const PaymentModel({
    required this.id,
    required this.orderId,
    required this.userId,
    required this.amount,
    this.currency,
    required this.provider,
    required this.status,
    required this.clientSecret,
    this.stripePaymentIntentId,
    this.stripeChargeId,
    this.stripeRefundId,
    this.metadata,
    this.createdAt,
    this.updatedAt,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentModelFromJson(json);

  Map<String, dynamic> toJson() => _$PaymentModelToJson(this);
}

@JsonSerializable()
class CreatePaymentIntentResponse {
  final String paymentId;
  final String clientSecret;
  final double amount;
  final String? currency;

  const CreatePaymentIntentResponse({
    required this.paymentId,
    required this.clientSecret,
    required this.amount,
     this.currency,
  });

  factory CreatePaymentIntentResponse.fromJson(Map<String, dynamic> json) =>
      _$CreatePaymentIntentResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CreatePaymentIntentResponseToJson(this);
}

@JsonSerializable()
class CreatePaymentIntentRequest {
  final String orderId;

  const CreatePaymentIntentRequest({required this.orderId});

  factory CreatePaymentIntentRequest.fromJson(Map<String, dynamic> json) =>
      _$CreatePaymentIntentRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreatePaymentIntentRequestToJson(this);
}
