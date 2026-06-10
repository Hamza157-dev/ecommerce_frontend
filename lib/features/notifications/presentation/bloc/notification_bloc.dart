import 'package:ecommerce_user/core/networking/error/api_exception.dart';
import 'package:ecommerce_user/core/services/error_display_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ecommerce_user/features/notifications/domain/repositories/notification_repository.dart';
import 'package:ecommerce_user/features/notifications/presentation/bloc/notification_event.dart';
import 'package:ecommerce_user/features/notifications/presentation/bloc/notification_state.dart';

class NotificationBloc
    extends Bloc<NotificationEvent, NotificationState> {
  final NotificationRepository notificationRepository;
  final ErrorDisplayService errorDisplayService;

  NotificationBloc(this.notificationRepository, this.errorDisplayService)
      : super(const NotificationState.initial()) {
    on<GetMyNotificationsEvent>(_onGetMyNotifications);
  }

  Future<void> _onGetMyNotifications(
    GetMyNotificationsEvent event,
    Emitter<NotificationState> emit,
  ) async {
    emit(const NotificationState.loading());

    try {
      final result = await notificationRepository.getMyNotifications();

      emit(NotificationState.loaded(
        notifications: result.notifications,
        pagination: result.pagination,
      ));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(NotificationState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }
}
