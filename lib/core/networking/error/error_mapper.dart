import 'package:dio/dio.dart';
import 'package:ecommerce_user/core/networking/error/api_error_type.dart';
import 'package:ecommerce_user/core/networking/error/api_exception.dart';

class ErrorMapper {
  /// Extracts message from Joi/Express-style response body.
  /// Use for all 4xx responses so the same logic applies app-wide.
  static String _messageFromResponse(dynamic data, String fallback) {
    if (data == null) return fallback;
    if (data is String) return data.isNotEmpty ? data : fallback;
    if (data is Map && data['message'] != null) {
      final msg = data['message'];
      return msg is String ? msg : msg.toString();
    }
    return fallback;
  }

  static ApiException fromDio(DioException error) {
    // Cancelled
    if (error.type == DioExceptionType.cancel) {
      return const ApiException(
        type: ApiErrorType.cancelled,
        message: 'Request cancelled',
      );
    }

    // Timeout
    if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.sendTimeout) {
      return const ApiException(
        type: ApiErrorType.timeout,
        message: 'Connection timeout',
      );
    }

    // No internet / socket
    if (error.type == DioExceptionType.connectionError) {
      return const ApiException(
        type: ApiErrorType.network,
        message: 'No internet connection',
      );
    }

    // Response errors
    final statusCode = error.response?.statusCode;

    final responseData = error.response?.data;

    if (statusCode != null) {
      switch (statusCode) {
        case 400:
          return ApiException(
            type: ApiErrorType.validation,
            message: _messageFromResponse(responseData, 'Bad request'),
            statusCode: statusCode,
            data: responseData,
          );
        case 401:
          return ApiException(
            type: ApiErrorType.unauthorized,
            message: _messageFromResponse(responseData, 'Unauthorized'),
            statusCode: statusCode,
            data: responseData,
          );
        case 403:
          return ApiException(
            type: ApiErrorType.forbidden,
            message: _messageFromResponse(responseData, 'Forbidden'),
            statusCode: statusCode,
            data: responseData,
          );
        case 404:
          return ApiException(
            type: ApiErrorType.notFound,
            message: _messageFromResponse(responseData, 'Not found'),
            statusCode: statusCode,
            data: responseData,
          );
        case 422:
          return ApiException(
            type: ApiErrorType.validation,
            message: _messageFromResponse(responseData, 'Validation error'),
            statusCode: statusCode,
            data: responseData,
          );
        default:
          if (statusCode >= 500) {
            return ApiException(
              type: ApiErrorType.server,
              message: _messageFromResponse(responseData, 'Server error'),
              statusCode: statusCode,
              data: responseData,
            );
          }
      }
    }

    // Fallback (e.g. other 4xx or missing status)
    return ApiException(
      type: ApiErrorType.unknown,
      message: _messageFromResponse(
        responseData,
        error.message ?? 'Unexpected error',
      ),
      statusCode: statusCode,
      data: responseData,
    );
  }
}
