import 'package:json_annotation/json_annotation.dart';

part 'update_profile_request.g.dart';

/// Aligned with backend updateUserService allowed fields: name, email, phone, address.
@JsonSerializable()
class UpdateProfileRequest {
  final String? name;
  final String? email;
  final String? phone;
  final List<String>? address;

  const UpdateProfileRequest({
    this.name,
    this.email,
    this.phone,
    this.address,
  });

  factory UpdateProfileRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateProfileRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateProfileRequestToJson(this);
}
