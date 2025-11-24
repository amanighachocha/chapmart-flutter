// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'orderModel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Order _$OrderFromJson(Map<String, dynamic> json) => Order(
      id: (json['id'] as num).toInt(),
      referenceNumber: json['reference_number'] as String,
      user: User.fromJson(json['user'] as Map<String, dynamic>),
      deliveryAddress: DeliveryAddress.fromJson(
          json['deliveryAddress'] as Map<String, dynamic>),
      shipments: (json['shipments'] as List<dynamic>?)
          ?.map((e) => Shipment.fromJson(e as Map<String, dynamic>))
          .toList(),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$OrderToJson(Order instance) => <String, dynamic>{
      'id': instance.id,
      'reference_number': instance.referenceNumber,
      'user': instance.user,
      'deliveryAddress': instance.deliveryAddress,
      'shipments': instance.shipments,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
