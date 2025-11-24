// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cartItemAttributesEntity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CartItemAttributesEntity _$CartItemAttributesEntityFromJson(
        Map<String, dynamic> json) =>
    CartItemAttributesEntity(
      store: Store.fromJson(json['store'] as Map<String, dynamic>),
      images: (json['images'] as List<dynamic>)
          .map((e) => ImageModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      currency: Currency.fromJson(json['currency'] as Map<String, dynamic>),
      stock: json['stock'] as String,
      weight: json['weight'] as String,
      applyPerItemShipping: json['applyPerItemShipping'] as String,
      cityDeliveryFee: json['cityDeliveryFee'] as String,
      intercityDeliveryFee: (json['intercityDeliveryFee'] as num).toDouble(),
      internationalDeliveryFee:
          (json['internationalDeliveryFee'] as num).toDouble(),
      expressCityDeliveryFee: json['expressCityDeliveryFee'] as String,
      expressIntercityDeliveryFee:
          (json['expressIntercityDeliveryFee'] as num).toDouble(),
      expressInternationalDeliveryFee:
          (json['expressInternationalDeliveryFee'] as num).toDouble(),
      tax: (json['tax'] as num).toInt(),
      color: json['color'] as String?,
      size: json['size'] as String?,
      affiliateClickId: (json['affiliateClickId'] as num?)?.toInt(),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$CartItemAttributesEntityToJson(
        CartItemAttributesEntity instance) =>
    <String, dynamic>{
      'store': instance.store,
      'images': instance.images,
      'currency': instance.currency,
      'stock': instance.stock,
      'weight': instance.weight,
      'applyPerItemShipping': instance.applyPerItemShipping,
      'cityDeliveryFee': instance.cityDeliveryFee,
      'intercityDeliveryFee': instance.intercityDeliveryFee,
      'internationalDeliveryFee': instance.internationalDeliveryFee,
      'expressCityDeliveryFee': instance.expressCityDeliveryFee,
      'expressIntercityDeliveryFee': instance.expressIntercityDeliveryFee,
      'expressInternationalDeliveryFee':
          instance.expressInternationalDeliveryFee,
      'tax': instance.tax,
      'color': instance.color,
      'size': instance.size,
      'affiliateClickId': instance.affiliateClickId,
      'notes': instance.notes,
    };
