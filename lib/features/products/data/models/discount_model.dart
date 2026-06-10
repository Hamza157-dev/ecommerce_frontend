import 'package:json_annotation/json_annotation.dart';

part 'discount_model.g.dart';

@JsonSerializable()
class DiscountModel {
  final bool isActive;
  final double discountPercentage;
  final DateTime? discountStartDate;
  final DateTime? discountEndDate;

  const DiscountModel({
    required this.isActive,
    required this.discountPercentage,
    this.discountStartDate,
    this.discountEndDate,
  });

  factory DiscountModel.fromJson(Map<String, dynamic> json) =>
      _$DiscountModelFromJson(json);

  Map<String, dynamic> toJson() => _$DiscountModelToJson(this);
}