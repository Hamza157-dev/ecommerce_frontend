import 'package:ecommerce_user/features/notifications/domain/entities/notification_entity.dart';

class NotificationListResult {
  final List<NotificationEntity> notifications;
  final NotificationPagination? pagination;

  const NotificationListResult({
    required this.notifications,
    this.pagination,
  });
}

class NotificationPagination {
  final int page;
  final int limit;
  final int total;
  final int totalPages;

  const NotificationPagination({
    required this.page,
    required this.limit,
    required this.total,
    required this.totalPages,
  });
}
