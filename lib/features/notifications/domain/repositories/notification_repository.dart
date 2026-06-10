import 'package:ecommerce_user/features/notifications/domain/entities/notification_list_result.dart';

abstract class NotificationRepository {
  Future<NotificationListResult> getMyNotifications({int? page, int? limit});
}
