// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favouriteModel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Favourite _$FavouriteFromJson(Map<String, dynamic> json) => Favourite(
  id: (json['id'] as num).toInt(),
  favourableId: json['favourable_id'] as String,
  favourableType: json['favourable_type'] as String,
  userId: json['user_id'] as String,
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
);

Map<String, dynamic> _$FavouriteToJson(Favourite instance) => <String, dynamic>{
  'id': instance.id,
  'favourable_id': instance.favourableId,
  'favourable_type': instance.favourableType,
  'user_id': instance.userId,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
};
