// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'productModel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Product _$ProductFromJson(Map<String, dynamic> json) => Product(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      description: json['description'] as String?,
      price: json['price'] as String,
      discount: json['discount'] as String,
      tax: json['tax'] as String,
      currency: Currency.fromJson(json['currency'] as Map<String, dynamic>),
      store: Store.fromJson(json['store'] as Map<String, dynamic>),
      favourites: (json['favourites'] as List<dynamic>?)
          ?.map((e) => Favourite.fromJson(e as Map<String, dynamic>))
          .toList(),
      images: (json['images'] as List<dynamic>?)
          ?.map((e) => ImageModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      brand: json['brand'] == null
          ? null
          : Brand.fromJson(json['brand'] as Map<String, dynamic>),
      category: json['category'] == null
          ? null
          : Subcategory.fromJson(json['category'] as Map<String, dynamic>),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
);

Map<String, dynamic> _$ProductToJson(Product instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'store': instance.store,
      'price': instance.price,
      'discount': instance.discount,
      'tax': instance.tax,
      'currency': instance.currency,
      'brand': instance.brand,
      'images': instance.images,
      'category': instance.category,
      'favourites': instance.favourites,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
};
