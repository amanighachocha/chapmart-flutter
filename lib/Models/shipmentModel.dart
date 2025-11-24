import 'package:json_annotation/json_annotation.dart';
import 'package:nextshop/models/storeModel.dart';
import 'package:nextshop/models/user_model.dart';

part 'shipmentModel.g.dart';

@JsonSerializable()
class Shipment{
  final int id;
  User customer;
  Store store;
  @JsonKey(name: 'tracking_id')
  String trackingId;
  @JsonKey(name: 'order_amount')
  double orderAmount;
  @JsonKey(name: 'delivery_amount')
  double deliveryAmount;
  String currency;
  @JsonKey(name: 'seller_confirmation_status')
  String sellerConfirmationStatus;
  @JsonKey(name: 'seller_confirmation_time')
  String sellerConfirmationTime;
  @JsonKey(name: 'delivery_period')
  String deliveryPeriod;
  @JsonKey(name: 'delivery_expected_time')
  String deliveryExpectedTime;
  @JsonKey(name: 'delivery_confirmation_status')
  String deliveryConfirmationStatus;
  @JsonKey(name: 'delivery_confirmation_time')
  String deliveryConfirmationTime;
  @JsonKey(name: 'delivery_decline_reason')
  String? deliveryDeclineReason;
  int? rating;
  String? review;
  @JsonKey(name: 'created_at')
  String? createdAt;
  @JsonKey(name: 'updated_at')
  String? updatedAt;

  Shipment({required this.id,
    required this.trackingId,
    required this.customer,
    required this.store,
    required this.orderAmount,
    required this.deliveryAmount,
    required this.currency,
    required this.sellerConfirmationStatus,
    required this.sellerConfirmationTime,
    required this.deliveryPeriod,
    required this.deliveryExpectedTime,
    required this.deliveryConfirmationStatus,
    required this.deliveryConfirmationTime,
    this.deliveryDeclineReason,
    this.rating,
    this.review,
    this.createdAt,
    this.updatedAt});

  factory Shipment.fromJson(Map<String, dynamic> json) =>
      _$ShipmentFromJson(json);

  Map<String, dynamic> toJson() => _$ShipmentToJson(this);
}