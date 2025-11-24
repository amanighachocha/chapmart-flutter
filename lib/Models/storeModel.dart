import 'package:json_annotation/json_annotation.dart';
import 'package:nextshop/models/countryModel.dart';

part 'storeModel.g.dart';

@JsonSerializable()
class Store{
  final int id;
  String name;
  String description;
  Country? country;
  String location;
  @JsonKey(name: 'account_balance')
  String accountBalance;
  String currency;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  Store({required this.id,
    required this.name,
    required this.description,
    required this.accountBalance,
    required this.currency,
    required this.location,
    this.country,
    this.createdAt,
    this.updatedAt});

  factory Store.fromJson(Map<String, dynamic> json) =>
      _$StoreFromJson(json);

  Map<String, dynamic> toJson() => _$StoreToJson(this);
}