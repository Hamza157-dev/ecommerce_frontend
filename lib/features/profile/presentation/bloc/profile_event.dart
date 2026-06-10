import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ecommerce_user/features/profile/data/models/update_profile_request.dart';

part 'profile_event.freezed.dart';

@freezed
class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.getProfile() = GetProfileEvent;

  const factory ProfileEvent.updateProfile({
    required UpdateProfileRequest request,
  }) = UpdateProfileEvent;
}
