// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
  id: json['id'] as String,
  email: json['email'] as String,
  name: json['name'] as String,
  phone: json['phone'] as String,
  address: (json['address'] as List<dynamic>).map((e) => e as String).toList(),
  fcmToken: (json['fcmToken'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  role: const UserRoleConverter().fromJson(json['role'] as String),
  isBanned: json['isBanned'] as bool?,
  verified: json['verified'] as bool?,
);

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
  'id': instance.id,
  'email': instance.email,
  'name': instance.name,
  'phone': instance.phone,
  'address': instance.address,
  'fcmToken': instance.fcmToken,
  'role': const UserRoleConverter().toJson(instance.role),
  'isBanned': instance.isBanned,
  'verified': instance.verified,
};
