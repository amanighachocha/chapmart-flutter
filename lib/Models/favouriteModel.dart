import 'package:json_annotation/json_annotation.dart';

part 'favourite_model.g.dart';

@JsonSerializable()
class Favourite{
  final int id;
  @JsonKey(name: 'favourable_id')
  String favourableId;
  @JsonKey(name: 'favourable_type')
  String favourableType;
  @JsonKey(name: 'user_id')
  String userId;
  @JsonKey(name: 'created_at')
  String? createdAt;
  @JsonKey(name: 'updated_at')
  String? updatedAt;

  Favourite({required this.id,
    required this.favourableId,
    required this.favourableType,
    required this.userId,
    this.createdAt,
    this.updatedAt});

  factory Favourite.fromJson(Map<String, dynamic> json) =>
      _$FavouriteFromJson(json);

  Map<String, dynamic> toJson() => _$FavouriteToJson(this);
}