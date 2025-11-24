// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shipmentModel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Shipment _$ShipmentFromJson(Map<String, dynamic> json) => Shipment(
      id: (json['id'] as num).toInt(),
      trackingId: json['tracking_id'] as String,
      customer: User.fromJson(json['customer'] as Map<String, dynamic>),
      store: Store.fromJson(json['store'] as Map<String, dynamic>),
      orderAmount: (json['order_amount'] as num).toDouble(),
      deliveryAmount: (json['delivery_amount'] as num).toDouble(),
      currency: json['currency'] as String,
      sellerConfirmationStatus: json['seller_confirmation_status'] as String,
      sellerConfirmationTime: json['seller_confirmation_time'] as String,
      deliveryPeriod: json['delivery_period'] as String,
      deliveryExpectedTime: json['delivery_expected_time'] as String,
      deliveryConfirmationStatus:
          json['delivery_confirmation_status'] as String,
      deliveryConfirmationTime: json['delivery_confirmation_time'] as String,
      deliveryDeclineReason: json['delivery_decline_reason'] as String?,
      rating: (json['rating'] as num?)?.toInt(),
      review: json['review'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$ShipmentToJson(Shipment instance) => <String, dynamic>{
      'id': instance.id,
      'customer': instance.customer,
      'store': instance.store,
      'tracking_id': instance.trackingId,
      'order_amount': instance.orderAmount,
      'delivery_amount': instance.deliveryAmount,
      'currency': instance.currency,
      'seller_confirmation_status': instance.sellerConfirmationStatus,
      'seller_confirmation_time': instance.sellerConfirmationTime,
      'delivery_period': instance.deliveryPeriod,
      'delivery_expected_time': instance.deliveryExpectedTime,
      'delivery_confirmation_status': instance.deliveryConfirmationStatus,
      'delivery_confirmation_time': instance.deliveryConfirmationTime,
      'delivery_decline_reason': instance.deliveryDeclineReason,
      'rating': instance.rating,
      'review': instance.review,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
