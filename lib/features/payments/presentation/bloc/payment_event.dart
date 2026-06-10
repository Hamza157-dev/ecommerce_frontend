import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_event.freezed.dart';

@freezed
class PaymentEvent with _$PaymentEvent {
  const factory PaymentEvent.createPaymentIntent({required String orderId}) =
      CreatePaymentIntentEvent;

  const factory PaymentEvent.reset() = ResetPaymentEvent;
}
