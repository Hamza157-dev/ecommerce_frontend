import 'package:ecommerce_user/core/networking/error/api_error_type.dart';
import 'package:ecommerce_user/core/networking/error/api_exception.dart';
import 'package:ecommerce_user/core/networking/network_info/network_info.dart';
import 'package:ecommerce_user/features/reviews/data/datasources/review_remote_data_source.dart';
import 'package:ecommerce_user/features/reviews/data/models/create_review_request.dart';
import 'package:ecommerce_user/features/reviews/data/models/review_model.dart';
import 'package:ecommerce_user/features/reviews/data/models/update_review_request.dart';
import 'package:ecommerce_user/features/reviews/domain/entities/pagination_entity.dart';
import 'package:ecommerce_user/features/reviews/domain/entities/review_entity.dart';
import 'package:ecommerce_user/features/reviews/domain/entities/review_list_result.dart';
import 'package:ecommerce_user/features/reviews/domain/repositories/review_repository.dart';

class ReviewRepositoryImpl implements ReviewRepository {
  final ReviewRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  ReviewRepositoryImpl({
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
  Future<ReviewListResult> getReviewsByProduct(String productId, {int? page, int? limit}) async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(() async {
      final result = await remoteDataSource.getReviewsByProduct(productId, page: page, limit: limit);
      return ReviewListResult(
        reviews: result.reviews.map((model) => _mapModelToEntity(model)).toList(),
        pagination: result.pagination != null
            ? PaginationEntity(
                page: result.pagination!.page,
                limit: result.pagination!.limit,
                total: result.pagination!.total,
                totalPages: result.pagination!.totalPages,
              )
            : null,
      );
    });
  }

  @override
  Future<ReviewListResult> getMyReviews({int? page, int? limit}) async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(() async {
      final result = await remoteDataSource.getMyReviews(page: page, limit: limit);
      return ReviewListResult(
        reviews: result.reviews.map((model) => _mapModelToEntity(model)).toList(),
        pagination: result.pagination != null
            ? PaginationEntity(
                page: result.pagination!.page,
                limit: result.pagination!.limit,
                total: result.pagination!.total,
                totalPages: result.pagination!.totalPages,
              )
            : null,
      );
    });
  }

  @override
  Future<ReviewEntity> createReview(CreateReviewRequest request) async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(() async {
      final model = await remoteDataSource.createReview(request);
      return _mapModelToEntity(model);
    });
  }

  @override
  Future<ReviewEntity> updateReview(
    String id,
    UpdateReviewRequest request,
  ) async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(() async {
      final model = await remoteDataSource.updateReview(id, request);
      return _mapModelToEntity(model);
    });
  }

  @override
  Future<void> deleteReview(String id) async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(() async {
      await remoteDataSource.deleteReview(id);
    });
  }

  ReviewEntity _mapModelToEntity(ReviewModel model) {
    return ReviewEntity(
      id: model.id,
      userId: model.userId,
      productId: model.productId,
      orderId: model.orderId,
      rating: model.rating,
      comment: model.comment,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
    );
  }
}
