import 'package:json_annotation/json_annotation.dart';
import 'package:nextshop/Models/favouriteModel.dart';
import 'package:nextshop/Models/imageModel.dart';
import 'package:nextshop/Models/currencyModel.dart';
import 'package:nextshop/Models/reviewModel.dart';
import 'package:nextshop/Models/storeModel.dart';
import 'package:nextshop/Models/brandModel.dart';
import 'package:nextshop/Models/subcategoryModel.dart';

part 'productModel.g.dart';

@JsonSerializable()
class Product{
  final int id;
  String name;
  String? description;
  Store store;
  String price;
  String discount;
  String tax;
  Currency currency;
  Brand? brand;
  Subcategory? category;
  List<Favourite>? favourites;
  List<ImageModel>? images;
  List<Review>? reviews;
  @JsonKey(name: 'created_at')
  String? createdAt;
  @JsonKey(name: 'updated_at')
  String? updatedAt;
  bool isFavourite;

  Product({required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.discount,
    required this.tax,
    required this.currency,
    required this.store,
    this.category,
    this.favourites,
    this.images,
    this.reviews,
    this.brand,
    this.createdAt,
    this.updatedAt,
    this.isFavourite = false});

  factory Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);

  Map<String, dynamic> toJson() => _$ProductToJson(this);
}