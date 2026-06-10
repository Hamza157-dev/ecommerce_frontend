import 'package:ecommerce_user/core/networking/error/api_error_type.dart';
import 'package:ecommerce_user/core/networking/error/api_exception.dart';
import 'package:ecommerce_user/core/networking/interceptors/token_provider.dart';
import 'package:ecommerce_user/core/networking/network_info/network_info.dart';
import 'package:ecommerce_user/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:ecommerce_user/features/auth/data/models/auth_response.dart';
import 'package:ecommerce_user/features/auth/data/models/forgot_password_request.dart';
import 'package:ecommerce_user/features/auth/data/models/login_request.dart';
import 'package:ecommerce_user/features/auth/data/models/register_request.dart';
import 'package:ecommerce_user/features/auth/data/models/resend_otp_request.dart';
import 'package:ecommerce_user/features/auth/data/models/reset_password_request.dart';
import 'package:ecommerce_user/features/auth/data/models/verify_email_request.dart';
import 'package:ecommerce_user/features/auth/domain/entities/user_entity.dart';
import 'package:ecommerce_user/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  final TokenProvider tokenProvider;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
    required this.tokenProvider,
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

  /// Saves tokens and maps AuthResponse to UserEntity
  Future<UserEntity> _handleAuthResponse(AuthResponse response) async {
    await tokenProvider.saveTokens(
      accessToken: response.accessToken,
      refreshToken: response.refreshToken,
    );

    return UserEntity(
      id: response.user.id,
      email: response.user.email,
      name: response.user.name,
      address: response.user.address,
      phone: response.user.phone,
      role: response.user.role,
    );
  }

  @override
  Future<UserEntity> login(LoginRequest request) async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(() async {
      final response = await remoteDataSource.login(request);
      return _handleAuthResponse(response);
    });
  }

  @override
  Future<UserEntity> register(RegisterRequest request) async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(() async {
      final response = await remoteDataSource.register(request);
      return _handleAuthResponse(response);
    });
  }

  @override
  Future<String> refreshToken() async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(() async {
      final refreshToken = await tokenProvider.getRefreshToken();
      if (refreshToken == null || refreshToken.isEmpty) {
        throw const ApiException(
          type: ApiErrorType.unauthorized,
          message: 'No refresh token available',
        );
      }

      final response = await remoteDataSource.refreshToken(refreshToken);
      await tokenProvider.saveTokens(
        accessToken: response.accessToken,
        refreshToken: response.refreshToken,
      );
      return 'Token refreshed successfully';
    });
  }

  @override
  Future<String> registerFcmToken(String fcmToken) async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(() async {
      await remoteDataSource.registerFcmToken(fcmToken);
      return 'FCM token registered successfully';
    });
  }

  @override
  Future<UserEntity> verifyEmail(VerifyEmailRequest request) async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(() async {
      final response = await remoteDataSource.verifyEmail(request);
      return _handleAuthResponse(response);
    });
  }

  @override
  Future<String> resendOtp(ResendOtpRequest request) async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(() async {
      await remoteDataSource.resendOtp(request);
      return 'OTP sent successfully';
    });
  }

  @override
  Future<String> forgotPassword(ForgotPasswordRequest request) async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(() async {
      await remoteDataSource.forgotPassword(request);
      return 'Password reset OTP sent successfully';
    });
  }

  @override
  Future<String> resetPassword(ResetPasswordRequest request) async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(() async {
      await remoteDataSource.resetPassword(request);
      return 'Password reset successfully';
    });
  }

  @override
  Future<String> logout() async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(() async {
      final refreshToken = await tokenProvider.getRefreshToken();
      await remoteDataSource.logout(refreshToken);
      await tokenProvider.clear();
      return 'Logged out successfully';
    });
  }
}
