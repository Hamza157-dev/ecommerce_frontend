import 'package:ecommerce_user/core/networking/error/api_error_type.dart';
import 'package:ecommerce_user/core/networking/error/api_exception.dart';
import 'package:ecommerce_user/core/networking/network_info/network_info.dart';
import 'package:ecommerce_user/features/auth/data/models/user_model.dart';
import 'package:ecommerce_user/features/auth/domain/entities/user_entity.dart';
import 'package:ecommerce_user/features/profile/data/datasources/profile_remote_data_source.dart';
import 'package:ecommerce_user/features/profile/data/models/update_profile_request.dart';
import 'package:ecommerce_user/features/profile/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  ProfileRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  /// Checks network connectivity and throws if not connected
  Future<void> _checkNetworkConnection() async {
    if (!await networkInfo.isConnected) {
      throw const ApiException(
        type: ApiErrorType.network,
        message: 'No internet connection',
      );
    }
  }

  /// Wraps async operations with error handling
  Future<T> _executeWithErrorHandling<T>(Future<T> Function() operation) async {
    try {
      return await operation();
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException(type: ApiErrorType.unknown, message: e.toString());
    }
  }

  /// Maps UserModel to UserEntity
  UserEntity _mapModelToEntity(UserModel model) {
    return UserEntity(
      id: model.id,
      email: model.email,
      name: model.name,
      address: model.address,
      phone: model.phone,
      role: model.role,
    );
  }

  @override
  Future<UserEntity> getProfile() async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(() async {
      final model = await remoteDataSource.getProfile();
      return _mapModelToEntity(model);
    });
  }

  @override
  Future<UserEntity> updateProfile(UpdateProfileRequest request) async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(() async {
      final model = await remoteDataSource.updateProfile(request);
      return _mapModelToEntity(model);
    });
  }
}
