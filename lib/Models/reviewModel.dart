import 'package:json_annotation/json_annotation.dart';

import 'package:nextshop/Models/user_model.dart';

part 'reviewModel.g.dart';

@JsonSerializable()
class Review{
  final int id;
  User user;
  String review;
  String rating;
  @JsonKey(name: 'created_at')
  String? createdAt;
  @JsonKey(name: 'updated_at')
  String? updatedAt;

  Review({required this.id,
    required this.user,
    required this.review,
    required this.rating,
    this.createdAt,
    this.updatedAt});

  factory Review.fromJson(Map<String, dynamic> json) =>
      _$ReviewFromJson(json);

  Map<String, dynamic> toJson() => _$ReviewToJson(this);
}