import 'package:ecommerce_user/features/auth/domain/entities/user_entity.dart';
import 'package:ecommerce_user/features/profile/data/models/update_profile_request.dart';

abstract class ProfileRepository {
  Future<UserEntity> getProfile();
  Future<UserEntity> updateProfile(UpdateProfileRequest request);
}
