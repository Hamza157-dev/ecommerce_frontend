import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ecommerce_user/features/reviews/data/models/create_review_request.dart';
import 'package:ecommerce_user/features/reviews/data/models/update_review_request.dart';

part 'review_event.freezed.dart';

@freezed
class ReviewEvent with _$ReviewEvent {
  const factory ReviewEvent.getReviewsByProduct({
    required String productId,
  }) = GetReviewsByProductEvent;

  const factory ReviewEvent.getMyReviews() = GetMyReviewsEvent;

  const factory ReviewEvent.createReview({
    required CreateReviewRequest request,
  }) = CreateReviewEvent;

  const factory ReviewEvent.updateReview({
    required String id,
    required UpdateReviewRequest request,
  }) = UpdateReviewEvent;

  const factory ReviewEvent.deleteReview({
    required String id,
  }) = DeleteReviewEvent;
}
