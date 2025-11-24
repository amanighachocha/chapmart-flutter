import 'dart:convert';
import 'package:nextshop/Utils/utils.dart';
import 'package:nextshop/Models/storeModel.dart';
import 'package:nextshop/Utils/constants.dart';
import 'package:http/http.dart' as http;

class StoreRepository {

  Future<List<Store>> getRecentStores() async {
    var endpointUrl = Uri.parse('${Constants.primaryHostUrl}/get-recent-stores');

    final token = await Util.getBearerToken();

    final response = await http.get(endpointUrl,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        });

    if (response.statusCode == 200) {
      final List<dynamic> decodedList = jsonDecode(response.body) as List;

      final List<Store> _storeList = decodedList.map((listItem) {
        return Store.fromJson(listItem);
      }).toList();

      print(_storeList[0].name);
      return _storeList;
    } else {
      throw Exception('API not successful!');
    }
  }
}