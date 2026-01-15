import 'dart:convert';
import 'package:nextshop/models/user_model.dart';
import 'package:nextshop/models/authEntity.dart';
import 'package:nextshop/utils/constants.dart';
import 'package:nextshop/utils/utils.dart';
import 'package:http/http.dart' as http;

class UserRepository {
  Future<AuthEntity?> authenticate(String email, String password) async {
    final url = Uri.parse('${Constants.primaryHostUrl}/login');

    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );
      print("Here in repository after call");

      if (response.statusCode == 200) {
        final decodedData = jsonDecode(response.body);
        final AuthEntity auth = AuthEntity.fromJson(decodedData);

        return auth; // Authentication successful
      } else {
        print('Failed to authenticate. Status code: ${response.statusCode}');
        return null; // Authentication failed
      }
    } catch (e) {
      print("error");
      print('An error occurred during authentication: $e');
      return null; // An error occurred
    }
  }
}
