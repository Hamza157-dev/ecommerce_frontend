import 'package:equatable/equatable.dart';

/// Aligned with backend notificationListResponse items (type, title, body, data, createdAt).
class NotificationEntity extends Equatable {
  final String id;
  final String type;
  final String title;
  final String body;
  final Map<String, dynamic>? data;
  final DateTime? createdAt;

  const NotificationEntity({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    this.data,
    this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    type,
    title,
    body,
    data,
    createdAt,
  ];
}

class FcmResponseEntity extends Equatable {
  final String? messageId;
  final bool? success;
  final String? error;

  const FcmResponseEntity({this.messageId, this.success, this.error});

  @override
  List<Object?> get props => [messageId, success, error];
}
