// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deliveryAddressModel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeliveryAddress _$DeliveryAddressFromJson(Map<String, dynamic> json) =>
    DeliveryAddress(
      id: (json['id'] as num).toInt(),
      address: json['address'] as String,
      location: json['location'] as String,
      city: json['city'] as String,
      phone: json['phone'] as String,
      country: Country.fromJson(json['country'] as Map<String, dynamic>),
      user: User.fromJson(json['user'] as Map<String, dynamic>),
      zipCode: json['zip_code'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$DeliveryAddressToJson(DeliveryAddress instance) =>
    <String, dynamic>{
      'id': instance.id,
      'address': instance.address,
      'location': instance.location,
      'city': instance.city,
      'country': instance.country,
      'user': instance.user,
      'phone': instance.phone,
      'zip_code': instance.zipCode,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
