import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ecommerce_user/features/notifications/domain/entities/notification_entity.dart';
import 'package:ecommerce_user/features/notifications/domain/entities/notification_list_result.dart';

part 'notification_state.freezed.dart';

@freezed
class NotificationState with _$NotificationState {
  const factory NotificationState.initial() = NotificationInitial;

  const factory NotificationState.loading() = NotificationLoading;

  const factory NotificationState.loaded({
    required List<NotificationEntity> notifications,
    NotificationPagination? pagination,
  }) = NotificationLoaded;

  const factory NotificationState.error({required String message}) =
      NotificationError;
}
