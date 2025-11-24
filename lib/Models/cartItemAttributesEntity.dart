import 'package:json_annotation/json_annotation.dart';
import 'package:nextshop/models/currencyModel.dart';
import 'package:nextshop/models/imageModel.dart';
import 'package:nextshop/models/storeModel.dart';

part 'cartItemAttributesEntity.g.dart';

@JsonSerializable()
class CartItemAttributesEntity {
  final Store store;
  final List<ImageModel> images;
  final Currency currency;
  final String stock;
  final String weight;
  final String applyPerItemShipping;
  final String cityDeliveryFee;
  final double intercityDeliveryFee;
  final double internationalDeliveryFee;
  final String expressCityDeliveryFee;
  final double expressIntercityDeliveryFee;
  final double expressInternationalDeliveryFee;
  int tax;
  String? color;
  String? size;
  int? affiliateClickId = 0;
  String? notes;

  CartItemAttributesEntity({
    required this.store,
    required this.images,
    required this.currency,
    required this.stock,
    required this.weight,
    required this.applyPerItemShipping,
    required this.cityDeliveryFee,
    required this.intercityDeliveryFee,
    required this.internationalDeliveryFee,
    required this.expressCityDeliveryFee,
    required this.expressIntercityDeliveryFee,
    required this.expressInternationalDeliveryFee,
    required this.tax,
    this.color,
    this.size,
    this.affiliateClickId,
    this.notes
  });

  factory CartItemAttributesEntity.fromJson(Map<String, dynamic> json) =>
      _$CartItemAttributesEntityFromJson(json);

  Map<String, dynamic> toJson() => _$CartItemAttributesEntityToJson(this);

}
