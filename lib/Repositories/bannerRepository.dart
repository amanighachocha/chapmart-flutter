import 'dart:convert';
import 'package:nextshop/Models/bannerModel.dart';
import 'package:nextshop/Utils/constants.dart';
import 'package:nextshop/Utils/utils.dart';
import 'package:http/http.dart' as http;

class BannerRepository {

  Future<List<BannerModel>> getSliders() async {
    var endpointUrl = Uri.parse('${Constants.primaryHostUrl}/get-sliders');

    final token = await Util.getBearerToken();

    final response = await http.get(endpointUrl,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        });

    if (response.statusCode == 200) {
      final Map<String, dynamic> decodedResponse = jsonDecode(response.body);

      final List<dynamic> decodedBannerList = decodedResponse['data']['banners'];

      final List<BannerModel> _bannerList = decodedBannerList.map((listItem) {
        return BannerModel.fromJson(listItem as Map<String, dynamic>);
      }).toList();

      return _bannerList;
    } else {
      throw Exception('API not successful!');
    }
  }
}