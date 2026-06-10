import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ecommerce_user/features/reviews/domain/entities/pagination_entity.dart';
import 'package:ecommerce_user/features/reviews/domain/entities/review_entity.dart';

part 'review_state.freezed.dart';

@freezed
class ReviewState with _$ReviewState {
  const factory ReviewState.initial() = ReviewInitial;

  const factory ReviewState.loading() = ReviewLoading;

  const factory ReviewState.loaded({
    required List<ReviewEntity> reviews,
    PaginationEntity? pagination,
  }) = ReviewLoaded;

  const factory ReviewState.reviewCreated({required ReviewEntity review}) =
      ReviewCreated;

  const factory ReviewState.reviewUpdated({required ReviewEntity review}) =
      ReviewUpdated;

  const factory ReviewState.reviewDeleted({String? deletedId}) = ReviewDeleted;

  const factory ReviewState.error({required String message}) = ReviewError;
}
