import 'package:dio/dio.dart';
import 'package:ecommerce_user/core/constants/api_constants.dart';
import 'package:ecommerce_user/core/networking/dio_client.dart';
import 'package:ecommerce_user/core/networking/error/error_mapper.dart';
import 'package:ecommerce_user/features/favorites/data/models/favorite_model.dart';

abstract class FavoriteRemoteDataSource {
  Future<List<String>> getFavorites();
  Future<void> addToFavorites(String productId);
  Future<void> removeFromFavorites(String productId);
  Future<bool> checkFavorite(String productId);
}

class FavoriteRemoteDataSourceImpl implements FavoriteRemoteDataSource {
  final DioClient dioClient;

  FavoriteRemoteDataSourceImpl(this.dioClient);

  @override
  Future<List<String>> getFavorites() async {
    try {
      final response = await dioClient.get(ApiEndPoints.favoritesMe);
      final data = response.data as Map<String, dynamic>;
      final favoritesResponse = FavoritesResponse.fromJson(data);
      return favoritesResponse.productIds;
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<void> addToFavorites(String productId) async {
    try {
      await dioClient.post(
        ApiEndPoints.addFavorite,
        data: {'productId': productId},
      );
      // Backend: favoriteResponse(favorite, 'Added to favorites') → { id, userId, productId, createdAt, message }
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<void> removeFromFavorites(String productId) async {
    try {
      await dioClient.delete(ApiEndPoints.removeFavorite(productId));
      // Backend: favoriteResponse(null, 'Removed from favorites') → { message } only
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<bool> checkFavorite(String productId) async {
    try {
      final response = await dioClient.get(
        ApiEndPoints.favoriteCheck(productId),
      );
      final data = response.data as Map<String, dynamic>;
      final checkResponse = CheckFavoriteResponse.fromJson(data);
      return checkResponse.isFavorited;
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }
}
