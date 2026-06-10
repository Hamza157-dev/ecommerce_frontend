import 'package:ecommerce_user/core/networking/error/api_error_type.dart';
import 'package:ecommerce_user/core/networking/error/api_exception.dart';
import 'package:ecommerce_user/core/networking/network_info/network_info.dart';
import 'package:ecommerce_user/features/notifications/data/datasources/notification_remote_data_source.dart';
import 'package:ecommerce_user/features/notifications/data/models/notification_model.dart';
import 'package:ecommerce_user/features/notifications/domain/entities/notification_entity.dart';
import 'package:ecommerce_user/features/notifications/domain/entities/notification_list_result.dart';
import 'package:ecommerce_user/features/notifications/domain/repositories/notification_repository.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  NotificationRepositoryImpl({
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

  NotificationEntity _mapModelToEntity(NotificationModel model) {
    return NotificationEntity(
      id: model.id,
      type: model.type,
      title: model.title,
      body: model.body,
      data: model.data,
      createdAt: model.createdAt,
    );
  }

  @override
  Future<NotificationListResult> getMyNotifications({int? page, int? limit}) async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(() async {
      final result =
          await remoteDataSource.getMyNotifications(page: page, limit: limit);
      return NotificationListResult(
        notifications:
            result.notifications.map((m) => _mapModelToEntity(m)).toList(),
        pagination: result.pagination != null
            ? NotificationPagination(
                page: result.pagination!.page,
                limit: result.pagination!.limit,
                total: result.pagination!.total,
                totalPages: result.pagination!.totalPages,
              )
            : null,
      );
    });
  }
}
