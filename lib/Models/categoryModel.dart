import 'package:json_annotation/json_annotation.dart';
import 'package:nextshop/Models/subcategoryModel.dart';

part 'categoryModel.g.dart';

@JsonSerializable()
class Category{
  final int id;
  String name;
  String? image;
  List<Subcategory>? subcategories;
  @JsonKey(name: 'created_at')
  String? createdAt;
  @JsonKey(name: 'updated_at')
  String? updatedAt;

  Category({
    required this.id,
    required this.name,
    required this.image,
    this.subcategories,
    this.createdAt,
    this.updatedAt});

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryToJson(this);
}