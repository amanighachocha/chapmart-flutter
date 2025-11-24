import 'package:nextshop/Models/user_model.dart';

class AuthEntity {
  User user;
  String token;

  AuthEntity({required this.user, required this.token});

  factory AuthEntity.fromJson(Map<String, dynamic> json) {
    return AuthEntity(
      user: User.fromJson(json['data']['user']),
      token: json['data']['access_token'],
    );
  }
}