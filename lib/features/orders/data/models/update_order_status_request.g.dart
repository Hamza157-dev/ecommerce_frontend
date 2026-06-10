// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_order_status_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateOrderStatusRequest _$UpdateOrderStatusRequestFromJson(
  Map<String, dynamic> json,
) => UpdateOrderStatusRequest(
  status: json['status'] as String,
  trackingNumber: json['trackingNumber'] as String?,
  orderNotes: json['orderNotes'] as String?,
);

Map<String, dynamic> _$UpdateOrderStatusRequestToJson(
  UpdateOrderStatusRequest instance,
) => <String, dynamic>{
  'status': instance.status,
  'trackingNumber': ?instance.trackingNumber,
  'orderNotes': ?instance.orderNotes,
};
