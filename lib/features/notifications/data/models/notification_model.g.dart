// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationModel _$NotificationModelFromJson(Map<String, dynamic> json) =>
    NotificationModel(
      id: json['id'] as String,
      type: json['type'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      data: json['data'] as Map<String, dynamic>?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$NotificationModelToJson(NotificationModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'title': instance.title,
      'body': instance.body,
      'data': instance.data,
      'createdAt': instance.createdAt?.toIso8601String(),
    };

FcmResponseModel _$FcmResponseModelFromJson(Map<String, dynamic> json) =>
    FcmResponseModel(
      messageId: json['messageId'] as String?,
      success: json['success'] as bool?,
      error: json['error'] as String?,
    );

Map<String, dynamic> _$FcmResponseModelToJson(FcmResponseModel instance) =>
    <String, dynamic>{
      'messageId': instance.messageId,
      'success': instance.success,
      'error': instance.error,
    };
