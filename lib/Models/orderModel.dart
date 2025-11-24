import 'package:json_annotation/json_annotation.dart';
import 'package:nextshop/models/user_model.dart';
import 'package:nextshop/models/shipmentModel.dart';
import 'package:nextshop/models/deliveryAddressModel.dart';


part 'orderModel.g.dart';

@JsonSerializable()
class Order{
  final int id;
  @JsonKey(name: 'reference_number')
  String referenceNumber;
  User user;
  DeliveryAddress deliveryAddress;
  List<Shipment>? shipments = [];
  @JsonKey(name: 'created_at')
  String? createdAt;
  @JsonKey(name: 'updated_at')
  String? updatedAt;

  Order({required this.id,
    required this.referenceNumber,
    required this.user,
    required this.deliveryAddress,
    this.shipments,
    this.createdAt,
    this.updatedAt});

  factory Order.fromJson(Map<String, dynamic> json) =>
      _$OrderFromJson(json);

  Map<String, dynamic> toJson() => _$OrderToJson(this);
}