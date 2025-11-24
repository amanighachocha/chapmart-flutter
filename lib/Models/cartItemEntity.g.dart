// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cartItemEntity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CartItemEntity _$CartItemEntityFromJson(Map<String, dynamic> json) =>
    CartItemEntity(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String?,
      price: (json['price'] as num).toDouble(),
      quantity: (json['quantity'] as num).toInt(),
      attributes: (json['attributes'] as List<dynamic>?)
          ?.map((e) =>
              CartItemAttributesEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CartItemEntityToJson(CartItemEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'price': instance.price,
      'quantity': instance.quantity,
      'attributes': instance.attributes,
    };
