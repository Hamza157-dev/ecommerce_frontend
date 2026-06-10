import 'package:ecommerce_user/features/payments/domain/entities/payment_entity.dart';

abstract class PaymentRepository {
  Future<CreatePaymentIntentEntity> createPaymentIntent(String orderId);
}
