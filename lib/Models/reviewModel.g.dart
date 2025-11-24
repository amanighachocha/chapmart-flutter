part of 'reviewModel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Review _$ReviewFromJson(Map<String, dynamic> json) => Review(
  id: json['id'] as int,
  user: User.fromJson(json['user'] as Map<String, dynamic>),
  review: json['review'] as String,
  rating: json['rating'] as String,
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
);

Map<String, dynamic> _$ReviewToJson(Review instance) => <String, dynamic>{
  'id': instance.id,
  'user': instance.user.toJson(),
  'review': instance.review,
  'rating': instance.rating,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
};