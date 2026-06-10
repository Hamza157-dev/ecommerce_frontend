import 'package:equatable/equatable.dart';

class FavoriteEntity extends Equatable {
  final String id;
  final String userId;
  final String productId;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const FavoriteEntity({
    required this.id,
    required this.userId,
    required this.productId,
    this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [id, userId, productId, createdAt, updatedAt];
}
