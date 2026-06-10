import 'package:json_annotation/json_annotation.dart';
import 'package:ecommerce_user/core/services/user_role.dart';

part 'user_model.g.dart';

/// Custom JSON converter for UserRole enum
class UserRoleConverter implements JsonConverter<UserRole, String> {
  const UserRoleConverter();

  @override
  UserRole fromJson(String json) => UserRole.fromString(json);

  @override
  String toJson(UserRole object) => object.value;
}

/// Aligned with backend userResponse (profile/getUser, updateUser).
@JsonSerializable()
class UserModel {
  final String id;
  final String email;
  final String name;
  final String phone;
  final List<String> address;
  final List<String>? fcmToken;
  @UserRoleConverter()
  final UserRole role;
  final bool? isBanned;
  final bool? verified;



  const UserModel({
    required this.id,
    required this.email,
    required this.name,
    required this.phone,
    required this.address,
     this.fcmToken,
    required this.role,
    required this.isBanned,
    required this.verified,

  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return _$UserModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}
