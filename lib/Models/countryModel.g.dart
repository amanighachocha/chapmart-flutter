// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'countryModel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Country _$CountryFromJson(Map<String, dynamic> json) => Country(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      isoCode2: json['iso_code_2'] as String,
      isoCode3: json['iso_code_3'] as String,
      flag: json['flag'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$CountryToJson(Country instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'iso_code_2': instance.isoCode2,
      'iso_code_3': instance.isoCode3,
      'flag': instance.flag,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
