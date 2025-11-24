import 'package:json_annotation/json_annotation.dart';

part 'imageModel.g.dart';

@JsonSerializable()
class ImageModel{
  final int id;
  String image;
  @JsonKey(name: 'created_at')
  String? createdAt;
  @JsonKey(name: 'updated_at')
  String? updatedAt;

  ImageModel({required this.id, required this.image, this.createdAt, this.updatedAt});

  factory ImageModel.fromJson(Map<String, dynamic> json) =>
      _$ImageModelFromJson(json);

  Map<String, dynamic> toJson() => _$ImageModelToJson(this);
}