import 'package:json_annotation/json_annotation.dart';

part 'currencyModel.g.dart';

@JsonSerializable()
class Currency{
  final int id;
  String name;
  String code;
  @JsonKey(name: 'usd_converted_rate')
  String usdConvertedRate;
  @JsonKey(name: 'created_at')
  String? createdAt;
  @JsonKey(name: 'updated_at')
  String? updatedAt;

  Currency({required this.id,
    required this.name,
    required this.code,
    required this.usdConvertedRate,
    this.createdAt,
    this.updatedAt});

  factory Currency.fromJson(Map<String, dynamic> json) =>
      _$CurrencyFromJson(json);

  Map<String, dynamic> toJson() => _$CurrencyToJson(this);
}