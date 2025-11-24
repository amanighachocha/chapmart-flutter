import 'dart:convert';
import 'package:nextshop/utils/utils.dart';
import 'package:nextshop/models/imageModel.dart';
import 'package:nextshop/utils/constants.dart';
import 'package:http/http.dart' as http;

class ImageRepository {

  Future<List<ImageModel>> getNetworkImages() async {
    var endpointUrl = Uri.parse('${Constants.primaryHostUrl}/get-images');

    final token = await Util.getBearerToken();

    final response = await http.get(endpointUrl,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        });

    if (response.statusCode == 200) {
      final List<dynamic> decodedList = jsonDecode(response.body) as List;

      final List<ImageModel> _imageList = decodedList.map((listItem) {
        return ImageModel.fromJson(listItem);
      }).toList();

      print(_imageList[0].image);
      return _imageList;
    } else {
      throw Exception('API not successful!');
    }
  }
}