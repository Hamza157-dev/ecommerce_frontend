import 'package:dio/dio.dart';
import 'package:ecommerce_user/core/constants/api_constants.dart';
import 'package:ecommerce_user/core/models/pagination_model.dart';
import 'package:ecommerce_user/core/networking/dio_client.dart';
import 'package:ecommerce_user/core/networking/error/error_mapper.dart';
import 'package:ecommerce_user/features/notifications/data/models/notification_model.dart';

/// Data-layer result; avoids name clash with domain NotificationListResult.
class NotificationListData {
  final List<NotificationModel> notifications;
  final PaginationModel? pagination;

  const NotificationListData({
    required this.notifications,
    this.pagination,
  });
}


abstract class NotificationRemoteDataSource {
  Future<NotificationListData> getMyNotifications({int? page, int? limit});
}

class NotificationRemoteDataSourceImpl implements NotificationRemoteDataSource {
  final DioClient dioClient;

  NotificationRemoteDataSourceImpl(this.dioClient);

  @override
  Future<NotificationListData> getMyNotifications({int? page, int? limit}) async {
    try {
      final queryParams = <String, dynamic>{};
      if (page != null) queryParams['page'] = page;
      if (limit != null) queryParams['limit'] = limit;

      final response = await dioClient.get(
        ApiEndPoints.myNotifications,
        queryParameters: queryParams.isNotEmpty ? queryParams : null,
      );

      final data = response.data;

      // Backend: { notifications: items, pagination: { page, limit, total, totalPages }, message? }
      if (data is Map<String, dynamic> && data.containsKey('notifications')) {
        final list = data['notifications'] as List<dynamic>? ?? [];
        final paginationJson = data['pagination'] as Map<String, dynamic>?;
        return NotificationListData(
          notifications: list
              .map((json) =>
                  NotificationModel.fromJson(json as Map<String, dynamic>))
              .toList(),
          pagination: paginationJson != null
              ? PaginationModel.fromJson(paginationJson)
              : null,
        );
      }

      // Fallback: direct list (no pagination)
      if (data is List) {
        return NotificationListData(
          notifications: data
              .map((json) =>
                  NotificationModel.fromJson(json as Map<String, dynamic>))
              .toList(),
        );
      }

      throw Exception('Unexpected response format: ${data.runtimeType}');
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }
}
