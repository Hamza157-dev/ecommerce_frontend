import 'package:dio/dio.dart';
import 'package:ecommerce_user/core/constants/api_constants.dart';
import 'package:ecommerce_user/core/networking/dio_client.dart';
import 'package:ecommerce_user/core/networking/error/error_mapper.dart';
import 'package:ecommerce_user/features/auth/data/models/user_model.dart';
import 'package:ecommerce_user/features/profile/data/models/update_profile_request.dart';

abstract class ProfileRemoteDataSource {
  Future<UserModel> getProfile();
  Future<UserModel> updateProfile(UpdateProfileRequest request);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final DioClient dioClient;

  ProfileRemoteDataSourceImpl(this.dioClient);

  @override
  Future<UserModel> getProfile() async {
    try {
      final response = await dioClient.get(ApiEndPoints.userMe);
      return UserModel.fromJson(response.data as Map<String, dynamic>? ?? {});
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<UserModel> updateProfile(UpdateProfileRequest request) async {
    try {
      final response = await dioClient.put(
        ApiEndPoints.userMe,
        data: request.toJson(),
      );
      return UserModel.fromJson(response.data as Map<String, dynamic>? ?? {});
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }
}
