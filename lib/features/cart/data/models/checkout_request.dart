import 'package:json_annotation/json_annotation.dart';

part 'checkout_request.g.dart';

@JsonSerializable()
class CheckoutRequest {
  final String shippingAddress;
  final String paymentMethod;

  @JsonKey(includeIfNull: false)
  final double? shippingPrice;

  @JsonKey(includeIfNull: false)
  final double? tax;

  @JsonKey(includeIfNull: false)
  final String? orderNotes;

  const CheckoutRequest({
    required this.shippingAddress,
    required this.paymentMethod,
    this.shippingPrice,
    this.tax,
    this.orderNotes,
  });

  factory CheckoutRequest.fromJson(Map<String, dynamic> json) =>
      _$CheckoutRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CheckoutRequestToJson(this);
}
