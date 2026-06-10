import 'package:ecommerce_user/features/reviews/data/models/create_review_request.dart';
import 'package:ecommerce_user/features/reviews/data/models/update_review_request.dart';
import 'package:ecommerce_user/features/reviews/domain/entities/review_entity.dart';
import 'package:ecommerce_user/features/reviews/domain/entities/review_list_result.dart';

abstract class ReviewRepository {
  Future<ReviewListResult> getReviewsByProduct(String productId, {int? page, int? limit});
  Future<ReviewListResult> getMyReviews({int? page, int? limit});
  Future<ReviewEntity> createReview(CreateReviewRequest request);
  Future<ReviewEntity> updateReview(String id, UpdateReviewRequest request);
  Future<void> deleteReview(String id);
}
