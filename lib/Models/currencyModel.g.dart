// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'currencyModel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Currency _$CurrencyFromJson(Map<String, dynamic> json) => Currency(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      code: json['code'] as String,
      usdConvertedRate: json['usd_converted_rate'] as String,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$CurrencyToJson(Currency instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'code': instance.code,
      'usd_converted_rate': instance.usdConvertedRate,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
