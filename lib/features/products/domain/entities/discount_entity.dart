import 'package:equatable/equatable.dart';

class DiscountEntity extends Equatable{
  final bool isActive;
  final double discountPercentage;
  final DateTime? discountStartDate;
  final DateTime? discountEndDate;

  const DiscountEntity({required this.isActive, required this.discountPercentage, required this.discountStartDate, required this.discountEndDate});

  @override
  List<Object?> get props => [isActive, discountPercentage, discountStartDate, discountEndDate];
}