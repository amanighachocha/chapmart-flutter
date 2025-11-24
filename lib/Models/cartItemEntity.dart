import 'package:json_annotation/json_annotation.dart';
import 'package:nextshop/models/cartItemAttributesEntity.dart';

part 'cartItemEntity.g.dart';

@JsonSerializable()
class CartItemEntity {
   final int id;
   final String? name; // Make name nullable
   final double price;
   final int quantity;
   final List<CartItemAttributesEntity>? attributes;

   CartItemEntity({
      required this.id,
      this.name,
      required this.price,
      required this.quantity,
      this.attributes
   });

   factory CartItemEntity.fromJson(Map<String, dynamic> json) =>
       _$CartItemEntityFromJson(json);

   Map<String, dynamic> toJson() => _$CartItemEntityToJson(this);
}
