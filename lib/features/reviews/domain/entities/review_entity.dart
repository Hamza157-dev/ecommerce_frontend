import 'package:equatable/equatable.dart';

class ReviewEntity extends Equatable {
  final String id;
  final String? comment;
  final int rating;
  final String userId;
  final String productId;
  final String orderId;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const ReviewEntity({
    required this.id,
    this.comment,
    required this.rating,
    required this.userId,
    required this.productId,
    required this.orderId,
    this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        comment,
        rating,
        userId,
        productId,
        orderId,
        createdAt,
        updatedAt,
      ];
}
