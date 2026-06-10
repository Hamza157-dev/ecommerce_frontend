import 'package:ecommerce_user/core/networking/error/api_error_type.dart';
import 'package:ecommerce_user/core/networking/error/api_exception.dart';
import 'package:ecommerce_user/core/networking/network_info/network_info.dart';
import 'package:ecommerce_user/features/payments/data/datasources/payment_remote_data_source.dart';
import 'package:ecommerce_user/features/payments/domain/entities/payment_entity.dart';
import 'package:ecommerce_user/features/payments/domain/repositories/payment_repository.dart';

class PaymentRepositoryImpl implements PaymentRepository {
  final PaymentRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  PaymentRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  /// Checks network connectivity and throws if not connected
  Future<void> _checkNetworkConnection() async {
    if (!await networkInfo.isConnected) {
      throw const ApiException(
        type: ApiErrorType.network,
        message: 'No internet connection',
      );
    }
  }

  /// Wraps async operations with error handling
  Future<T> _executeWithErrorHandling<T>(Future<T> Function() operation) async {
    try {
      return await operation();
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException(type: ApiErrorType.unknown, message: e.toString());
    }
  }

  @override
  Future<CreatePaymentIntentEntity> createPaymentIntent(String orderId) async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(() async {
      final response = await remoteDataSource.createPaymentIntent(orderId);
      return CreatePaymentIntentEntity(
        paymentId: response.paymentId,
        clientSecret: response.clientSecret,
        amount: response.amount,
        currency: response.currency,
      );
    });
  }
}
