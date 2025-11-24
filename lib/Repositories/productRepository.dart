import 'dart:convert';
import 'package:nextshop/Models/productModel.dart';
import 'package:nextshop/Models/cartItemEntity.dart';
import 'package:nextshop/Utils/constants.dart';
import 'package:http/http.dart' as http;
import 'package:nextshop/Utils/utils.dart';

class ProductRepository {

  Future<List<Product>> getRecentProducts() async {
    var endpointUrl = Uri.parse('${Constants.primaryHostUrl}/get-recent-products');

    final token = await Util.getBearerToken();

    final response = await http.get(endpointUrl,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${token}',
        });

    if (response.statusCode == 200) {
      final Map<String, dynamic> decodedResponse = jsonDecode(response.body);

      final List<dynamic> decodedProductList = decodedResponse['data']['products'];

      final List<Product> _productList = decodedProductList.map((listItem) {
        return Product.fromJson(listItem as Map<String, dynamic>);
      }).toList();

      return _productList;
    } else {
      throw Exception('API not successful!');
    }
  }

  Future<List<Product>> getCategoryProducts(int categoryId) async {
    var endpointUrl = Uri.parse('${Constants.primaryHostUrl}/get-category-products/${categoryId}');

    final token = await Util.getBearerToken();

    final response = await http.get(endpointUrl,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${token}',
        });

    if (response.statusCode == 200) {
      final Map<String, dynamic> decodedResponse = jsonDecode(response.body);

      final List<dynamic> decodedProductList = decodedResponse['data']['products'];

      final List<Product> _productList = decodedProductList.map((listItem) {
        return Product.fromJson(listItem as Map<String, dynamic>);
      }).toList();

      return _productList;
    } else {
      throw Exception('API not successful! status ${response.statusCode} categoryID ${categoryId}');
    }
  }

  Future<List<Product>> getParentCategoryProducts(int categoryId) async {
    var endpointUrl = Uri.parse('${Constants.primaryHostUrl}/get-parent-category-products/${categoryId}');

    final token = await Util.getBearerToken();

    final response = await http.get(endpointUrl,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${token}',
        });

    if (response.statusCode == 200) {
      final Map<String, dynamic> decodedResponse = jsonDecode(response.body);

      final List<dynamic> decodedProductList = decodedResponse['data']['products'];

      final List<Product> _productList = decodedProductList.map((listItem) {
        return Product.fromJson(listItem as Map<String, dynamic>);
      }).toList();

      return _productList;
    } else {
      throw Exception('API not successful!');
    }
  }

  Future<Product> getSpecificProduct(int productId) async {
    var endpointUrl = Uri.parse('${Constants.primaryHostUrl}/get-product/${productId}');

    final token = await Util.getBearerToken();

    final response = await http.get(endpointUrl,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${token}',
        });

    if (response.statusCode == 200) {
      final Map<String, dynamic> decodedResponse = jsonDecode(response.body);

      final dynamic decodedProduct = decodedResponse['data']['product'];

      final Product _product = Product.fromJson(decodedProduct);

      return _product;
    } else {
      throw Exception('API not successful!');
    }
  }

  Future<List<CartItemEntity>> addProductToCart(int productId, int quantity, String? color, String? size) async {
    var endpointUrl = Uri.parse('${Constants.primaryHostUrl}/add-product-to-cart');

    final token = await Util.getBearerToken();

    final response = await http.post(endpointUrl,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${token}',
        },
        body: jsonEncode({
          'product_id': productId,
          'quantity': quantity,
          'color': color,
          'size': size
        }));

    if (response.statusCode == 200) {
      final List<dynamic> decodedList = jsonDecode(response.body) as List;

      final List<CartItemEntity> _cartItemList = decodedList.map((listItem) {
        return CartItemEntity.fromJson(listItem);
      }).toList();

      print(_cartItemList[0].id);
      return _cartItemList;
    } else {
      throw Exception('API not successful!');
    }
  }

  Future<List<CartItemEntity>> updateCart(int productId, int quantity, String? color, String? size) async {
    var endpointUrl = Uri.parse('${Constants.primaryHostUrl}/update-cart');

    final token = await Util.getBearerToken();

    final response = await http.post(endpointUrl,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${token}',
        },
        body: jsonEncode({
          'product_id': productId,
          'quantity': quantity,
          'color': color,
          'size': size
        }));

    if (response.statusCode == 200) {
      final List<dynamic> decodedList = jsonDecode(response.body) as List;

      final List<CartItemEntity> _cartItemList = decodedList.map((listItem) {
        return CartItemEntity.fromJson(listItem);
      }).toList();

      print(_cartItemList[0].id);
      return _cartItemList;
    } else {
      throw Exception('API not successful!');
    }
  }

  Future<List<CartItemEntity>> deleteCartProduct(int productId) async {
    var endpointUrl = Uri.parse('${Constants.primaryHostUrl}/delete-cart-product');

    final token = await Util.getBearerToken();

    final response = await http.post(endpointUrl,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${token}',
        },
        body: jsonEncode({
          'product_id': productId,
        }));

    if (response.statusCode == 200) {
      final List<dynamic> decodedList = jsonDecode(response.body) as List;

      final List<CartItemEntity> _cartItemList = decodedList.map((listItem) {
        return CartItemEntity.fromJson(listItem);
      }).toList();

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
          'Authorization': 'Bearer ${token}',
        },
        body: jsonEncode({}));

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
