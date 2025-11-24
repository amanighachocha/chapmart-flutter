import 'package:json_annotation/json_annotation.dart';

part 'brandModel.g.dart';

@JsonSerializable()
class Brand{
  final int id;
  String name;
  String image;
  @JsonKey(name: 'created_at')
  String? createdAt;
  @JsonKey(name: 'updated_at')
  String? updatedAt;

  Brand({required this.id,
    required this.name,
    required this.image,
    this.createdAt,
    this.updatedAt});

  factory Brand.fromJson(Map<String, dynamic> json) =>
      _$BrandFromJson(json);

  Map<String, dynamic> toJson() => _$BrandToJson(this);
}