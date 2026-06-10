import 'package:ecommerce_user/core/networking/error/api_error_type.dart';
import 'package:ecommerce_user/core/networking/error/api_exception.dart';
import 'package:ecommerce_user/core/networking/network_info/network_info.dart';
import 'package:ecommerce_user/features/favorites/data/datasources/favorite_remote_data_source.dart';
import 'package:ecommerce_user/features/favorites/domain/repositories/favorite_repository.dart';

class FavoriteRepositoryImpl implements FavoriteRepository {
  final FavoriteRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  FavoriteRepositoryImpl({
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

  @override
  Future<List<String>> getFavorites() async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(() => remoteDataSource.getFavorites());
  }

  @override
  Future<void> addToFavorites(String productId) async {
    await _checkNetworkConnection();
    await _executeWithErrorHandling(
      () => remoteDataSource.addToFavorites(productId),
    );
  }

  @override
  Future<void> removeFromFavorites(String productId) async {
    await _checkNetworkConnection();
    await _executeWithErrorHandling(
      () => remoteDataSource.removeFromFavorites(productId),
    );
  }

  @override
  Future<bool> checkFavorite(String productId) async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(
      () => remoteDataSource.checkFavorite(productId),
    );
  }
}
