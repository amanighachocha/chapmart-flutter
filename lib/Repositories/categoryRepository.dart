import 'dart:convert';
import 'package:nextshop/Models/categoryModel.dart';
import 'package:nextshop/Utils/constants.dart';
import 'package:nextshop/Utils/utils.dart';
import 'package:http/http.dart' as http;

class CategoryRepository {

  Future<List<Category>> getParentCategories() async {
    var endpointUrl = Uri.parse('${Constants.primaryHostUrl}/get-parent-categories');

    final token = await Util.getBearerToken();

    final response = await http.get(endpointUrl,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        });

    if (response.statusCode == 200) {
      final Map<String, dynamic> decodedResponse = jsonDecode(response.body);

      final List<dynamic> decodedCategoryList = decodedResponse['data']['categories'];

      final List<Category> _categoryList = decodedCategoryList.map((listItem) {
        return Category.fromJson(listItem as Map<String, dynamic>);
      }).toList();

      return _categoryList;
    } else {
      throw Exception('API not successful!');
    }
  }
}