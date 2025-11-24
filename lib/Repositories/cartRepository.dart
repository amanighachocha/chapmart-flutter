import 'dart:convert';
import 'package:nextshop/models/cartItemEntity.dart';
import 'package:nextshop/utils/constants.dart';
import 'package:http/http.dart' as http;

import '../models/productModel.dart';
import '../utils/utils.dart';

class CartRepository {

  Future<List<Product>> addProductToCart(int productId, int quantity, String? color, String? size) async {
    var endpointUrl = Uri.parse('${Constants.primaryHostUrl}/add-product-to-cart');

    final token = await Util.getBearerToken();

    final response = await http.post(endpointUrl,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: {
          'product_id': productId,
          'quantity': quantity,
          'color': color,
          'size': size
        });

    if (response.statusCode == 200) {
      final List<dynamic> decodedList = jsonDecode(response.body) as List;

      final List<Product> _cartItemList = decodedList.map((listItem) {
        return CartItemEntity.fromJson(listItem);
      }).cast<Product>().toList();

      print(_cartItemList[0].id);
      return _cartItemList;
    } else {
      throw Exception('API not successful!');
    }
  }

  Future<List<Product>> updateCart(int productId, int quantity, String? color, String? size) async {
    var endpointUrl = Uri.parse('${Constants.primaryHostUrl}/update-cart');

    final token = await Util.getBearerToken();

    final response = await http.post(endpointUrl,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: {
          'product_id': productId,
          'quantity': quantity,
          'color': color,
          'size': size
        });

    if (response.statusCode == 200) {
      final List<dynamic> decodedList = jsonDecode(response.body) as List;

      final List<Product> _cartItemList = decodedList.map((listItem) {
        return CartItemEntity.fromJson(listItem);
      }).cast<Product>().toList();

      print(_cartItemList[0].id);
      return _cartItemList;
    } else {
      throw Exception('API not successful!');
    }
  }

  Future<List<Product>> deleteCartProduct(int productId) async {
    var endpointUrl = Uri.parse('${Constants.primaryHostUrl}/delete-cart-product');

    final token = await Util.getBearerToken();

    final response = await http.post(endpointUrl,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: {
          'product_id': productId,
        });

    if (response.statusCode == 200) {
      final List<dynamic> decodedList = jsonDecode(response.body) as List;

      final List<Product> _cartItemList = decodedList.map((listItem) {
        return CartItemEntity.fromJson(listItem);
      }).cast<Product>().toList();

      print(_cartItemList[0].id);
      return _cartItemList;
    } else {
      throw Exception('API not successful!');
    }
  }

  Future<List<Product>> emptyCartProducts() async {
    var endpointUrl = Uri.parse('${Constants.primaryHostUrl}/empty-cart');

    final token = await Util.getBearerToken();

    final response = await http.post(endpointUrl,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: {});

    if (response.statusCode == 200) {
      final List<dynamic> decodedList = jsonDecode(response.body) as List;

      final List<Product> _cartItemList = decodedList.map((listItem) {
        return Product.fromJson(listItem);
      }).toList();

      print(_cartItemList[0].id);
      return _cartItemList;
    } else {
      throw Exception('API not successful!');
    }
  }
}