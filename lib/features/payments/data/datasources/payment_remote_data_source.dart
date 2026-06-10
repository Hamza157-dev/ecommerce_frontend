import 'package:dio/dio.dart';
import 'package:ecommerce_user/core/constants/api_constants.dart';
import 'package:ecommerce_user/core/networking/dio_client.dart';
import 'package:ecommerce_user/core/networking/error/error_mapper.dart';
import 'package:ecommerce_user/features/payments/data/models/payment_model.dart';

abstract class PaymentRemoteDataSource {
  Future<CreatePaymentIntentResponse> createPaymentIntent(String orderId);
}

class PaymentRemoteDataSourceImpl implements PaymentRemoteDataSource {
  final DioClient dioClient;

  PaymentRemoteDataSourceImpl(this.dioClient);

  @override
  Future<CreatePaymentIntentResponse> createPaymentIntent(
    String orderId,
  ) async {
    try {
      final response = await dioClient.post(
        ApiEndPoints.createPaymentIntent,
        data: CreatePaymentIntentRequest(orderId: orderId).toJson(),
      );
      return CreatePaymentIntentResponse.fromJson(
        response.data as Map<String, dynamic>? ?? {},
      );
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }
}
