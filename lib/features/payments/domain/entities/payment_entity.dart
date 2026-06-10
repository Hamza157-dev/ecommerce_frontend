import 'package:equatable/equatable.dart';

class PaymentEntity extends Equatable {
  final String id;
  final String orderId;
  final String userId;
  final double amount;
  final String currency;
  final String provider;
  final String status;
  final String clientSecret;
  final String? stripePaymentIntentId;
  final String? stripeChargeId;
  final String? stripeRefundId;
  final Map<String, dynamic>? metadata;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const PaymentEntity({
    required this.id,
    required this.orderId,
    required this.userId,
    required this.amount,
    required this.currency,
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

  @override
  List<Object?> get props => [
    id,
    orderId,
    userId,
    amount,
    currency,
    provider,
    status,
    clientSecret,
    stripePaymentIntentId,
    stripeChargeId,
    stripeRefundId,
    metadata,
    createdAt,
    updatedAt,
  ];
}

class CreatePaymentIntentEntity extends Equatable {
  final String paymentId;
  final String clientSecret;
  final double amount;
  final String? currency;

  const CreatePaymentIntentEntity({
    required this.paymentId,
    required this.clientSecret,
    required this.amount,
    this.currency = 'usd',
  });

  @override
  List<Object?> get props => [ paymentId, clientSecret, amount, currency];
}
