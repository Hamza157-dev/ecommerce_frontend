import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ecommerce_user/features/payments/domain/entities/payment_entity.dart';

part 'payment_state.freezed.dart';

@freezed
class PaymentState with _$PaymentState {
  const factory PaymentState.initial() = PaymentInitial;

  const factory PaymentState.loading() = PaymentLoading;

  const factory PaymentState.paymentIntentCreated({
    required CreatePaymentIntentEntity paymentIntent,
  }) = PaymentIntentCreated;

  const factory PaymentState.error({required String message}) = PaymentError;
}
