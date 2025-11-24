import 'package:json_annotation/json_annotation.dart';
import 'package:nextshop/models/countryModel.dart';
import 'package:nextshop/models/user_model.dart';

part 'deliveryAddressModel.g.dart';

@JsonSerializable()
class DeliveryAddress{
  final int id;
  String address;
  String location;
  String city;
  Country country;
  User user;
  String phone;
  @JsonKey(name: 'zip_code')
  String? zipCode;
  @JsonKey(name: 'created_at')
  String? createdAt;
  @JsonKey(name: 'updated_at')
  String? updatedAt;

  DeliveryAddress({required this.id,
    required this.address,
    required this.location,
    required this.city,
    required this.phone,
    required this.country,
    required this.user,
    this.zipCode,
    this.createdAt,
    this.updatedAt});

  factory DeliveryAddress.fromJson(Map<String, dynamic> json) =>
      _$DeliveryAddressFromJson(json);

  Map<String, dynamic> toJson() => _$DeliveryAddressToJson(this);
}