import 'package:dio/dio.dart';
import 'package:ecommerce_user/core/constants/api_constants.dart';
import 'package:ecommerce_user/core/networking/dio_client.dart';
import 'package:ecommerce_user/core/networking/error/error_mapper.dart';
import 'package:ecommerce_user/features/reviews/data/models/create_review_request.dart';
import 'package:ecommerce_user/core/models/pagination_model.dart';
import 'package:ecommerce_user/features/reviews/data/models/review_model.dart';
import 'package:ecommerce_user/features/reviews/data/models/update_review_request.dart';

abstract class ReviewRemoteDataSource {
  Future<ReviewListData> getReviewsByProduct(String productId, {int? page, int? limit});
  Future<ReviewListData> getMyReviews({int? page, int? limit});
  Future<ReviewModel> createReview(CreateReviewRequest request);
  Future<ReviewModel> updateReview(String id, UpdateReviewRequest request);
  Future<void> deleteReview(String id);
}

/// Data-layer result for list endpoints (avoids name clash with domain ReviewListResult).
class ReviewListData {
  final List<ReviewModel> reviews;
  final PaginationModel? pagination;

  const ReviewListData({required this.reviews, this.pagination});
}


class ReviewRemoteDataSourceImpl implements ReviewRemoteDataSource {
  final DioClient dioClient;

  ReviewRemoteDataSourceImpl(this.dioClient);

  @override
  Future<ReviewListData> getReviewsByProduct(String productId, {int? page, int? limit}) async {
    try {
      final queryParams = <String, dynamic>{};
      if (page != null) queryParams['page'] = page;
      if (limit != null) queryParams['limit'] = limit;
      final response = await dioClient.get(
        ApiEndPoints.productReviews(productId),
        queryParameters: queryParams.isNotEmpty ? queryParams : null,
      );
      final data = response.data as Map<String, dynamic>? ?? {};
      final reviews = data['reviews'] as List<dynamic>? ?? [];
      final paginationJson = data['pagination'] as Map<String, dynamic>?;
      return ReviewListData(
        reviews: reviews
            .map((json) => ReviewModel.fromJson(json as Map<String, dynamic>))
            .toList(),
        pagination: paginationJson != null ? PaginationModel.fromJson(paginationJson) : null,
      );
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<ReviewListData> getMyReviews({int? page, int? limit}) async {
    try {
      final queryParams = <String, dynamic>{};
      if (page != null) queryParams['page'] = page;
      if (limit != null) queryParams['limit'] = limit;
      final response = await dioClient.get(
        ApiEndPoints.myReviews,
        queryParameters: queryParams.isNotEmpty ? queryParams : null,
      );
      final data = response.data as Map<String, dynamic>? ?? {};
      final reviews = data['reviews'] as List<dynamic>? ?? [];
      final paginationJson = data['pagination'] as Map<String, dynamic>?;
      return ReviewListData(
        reviews: reviews
            .map((json) => ReviewModel.fromJson(json as Map<String, dynamic>))
            .toList(),
        pagination: paginationJson != null ? PaginationModel.fromJson(paginationJson) : null,
      );
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<ReviewModel> createReview(CreateReviewRequest request) async {
    try {
      final response = await dioClient.post(
        ApiEndPoints.createReview,
        data: request.toJson(),
      );
      return ReviewModel.fromJson(response.data as Map<String, dynamic>? ?? {});
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<ReviewModel> updateReview(
    String id,
    UpdateReviewRequest request,
  ) async {
    try {
      final response = await dioClient.put(
        ApiEndPoints.updateReview(id),
        data: request.toJson(),
      );
      return ReviewModel.fromJson(response.data as Map<String, dynamic>? ?? {});
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<void> deleteReview(String id) async {
    try {
      await dioClient.delete(ApiEndPoints.deleteReview(id));
      // Backend returns only { message: 'Review deleted successfully' }, no review body
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }
}
