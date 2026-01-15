import 'package:flutter/material.dart';
import 'package:nextshop/Utils/debugger_print.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:nextshop/repositories/userRepository.dart';
import 'package:nextshop/models/authEntity.dart';

import '../Models/productModel.dart';
import '../Utils/utils.dart';

class AuthService extends ChangeNotifier {
  final UserRepository userRepository = UserRepository();
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<SharedPreferences> get _prefsInstance async {
    if (_prefs == null) {
      await init();
    }
    return _prefs!;
  }

  Future<bool> loginUser(String email, String password) async {
    try {
      final AuthEntity? auth =
          await userRepository.authenticate(email, password);
      if (auth != null) {
        final prefs = await _prefsInstance;

        prefs.setString('authToken', auth.token);
        prefs.setInt('authId', auth.user!.id);
        prefs.setString('authFirstName', auth.user!.firstName!);
        prefs.setString('authLastName', auth.user!.lastName!);
        prefs.setString('authUsername', auth.user!.username!);
        prefs.setString('authEmail', auth.user!.email!);
        prefs.setString('authPhone', auth.user!.phone!);
        prefs.setString('authIsActive', auth.user!.isActive!);
        prefs.setString('authCreatedAt', auth.user!.createdAt!);
        prefs.setString('authUpdatedAt', auth.user!.updatedAt!);
        prefs.setString('authAvatarUrl', Util.userAvatar(auth.user));
        prefs.setString('authAccountBalance',
            Util.currencyFormat(auth.user!.accountBalance!));
        prefs.setString('authCurrency', auth.user!.currency!);
        prefs.setBool('isLoggedIn', true);
        print(getUsername());

        return true;
      } else {
        return false;
      }
    } catch (e) {
      debuggerPrint("Error: ${e.toString()}");
      return false;
    }
  }

  Future<bool> isLoggedIn() async {
    final prefs = await _prefsInstance;
    String? token = prefs.getString('authToken');
    return token != null;
  }

  Future<void> logoutUser() async {
    final prefs = await _prefsInstance;
    prefs.clear();
  }

  Future<String> getUsername() async {
    final prefs = await _prefsInstance;
    return prefs.getString('authUsername') ?? 'User';
  }

  Future<String> _getAccountBalance() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String balance = prefs.getString('authAccountBalance') ?? '0.00';
    String currency = prefs.getString('authCurrency') ?? 'TZS';
    return '$balance $currency';
  }

  Future<String> getFullName() async {
    final prefs = await _prefsInstance;
    return '${prefs.getString('authFirstName')} ${prefs.getString('authLastName')}' ??
        'User';
  }

  Future<String> getId() async {
    final prefs = await _prefsInstance;
    return prefs.getString('authId') ?? '0';
  }

  Future<void> updateUserName(String newName) async {
    final prefs = await _prefsInstance;
    prefs.setString('authUsername', newName);
    notifyListeners();
  }

  Future<bool> authFavours(Product product) async {
    if (product.favourites != null) {
      String userId = await getId();
      return product.favourites!.any((e) => e.userId == userId);
    }
    return false;
  }
}
