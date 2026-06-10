import 'package:ecommerce_user/features/reviews/domain/entities/pagination_entity.dart';
import 'package:ecommerce_user/features/reviews/domain/entities/review_entity.dart';

class ReviewListResult {
  final List<ReviewEntity> reviews;
  final PaginationEntity? pagination;

  const ReviewListResult({required this.reviews, this.pagination});
}
