import 'package:json_annotation/json_annotation.dart';

part 'subcategoryModel.g.dart';

@JsonSerializable()
class Subcategory{
  final int id;
  String name;
  String? image;
  @JsonKey(name: 'created_at')
  String? createdAt;
  @JsonKey(name: 'updated_at')
  String? updatedAt;

  Subcategory({
    required this.id,
    required this.name,
    required this.image,
    this.createdAt,
    this.updatedAt});

  factory Subcategory.fromJson(Map<String, dynamic> json) =>
      _$SubcategoryFromJson(json);

  Map<String, dynamic> toJson() => _$SubcategoryToJson(this);
}