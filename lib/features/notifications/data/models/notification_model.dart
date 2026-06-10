import 'package:json_annotation/json_annotation.dart';

part 'notification_model.g.dart';

@JsonSerializable()
class NotificationModel {
  final String id;
  final String type;
  final String title;
  final String body;
  final Map<String, dynamic>? data;
  final DateTime? createdAt;

  const NotificationModel({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    this.data,
    this.createdAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationModelFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationModelToJson(this);
}

@JsonSerializable()
class FcmResponseModel {
  final String? messageId;
  final bool? success;
  final String? error;

  const FcmResponseModel({this.messageId, this.success, this.error});

  factory FcmResponseModel.fromJson(Map<String, dynamic> json) =>
      _$FcmResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$FcmResponseModelToJson(this);
}
