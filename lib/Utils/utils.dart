import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:nextshop/utils/constants.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../Models/productModel.dart';
import '../Models/reviewModel.dart';
import '../Models/user_model.dart';
import 'package:html/parser.dart';

class Util{

  static String? validateEmail(String? value) {
    const pattern = r"(?:[a-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\.[a-z0-9!#$%&'"
        r'*+/=?^_`{|}~-]+)*|"(?:[\x01-\x08\x0b\x0c\x0e-\x1f\x21\x23-\x5b\x5d-'
        r'\x7f]|\\[\x01-\x09\x0b\x0c\x0e-\x7f])*")@(?:(?:[a-z0-9](?:[a-z0-9-]*'
        r'[a-z0-9])?\.)+[a-z0-9](?:[a-z0-9-]*[a-z0-9])?|\[(?:(?:(2(5[0-5]|[0-4]'
        r'[0-9])|1[0-9][0-9]|[1-9]?[0-9]))\.){3}(?:(2(5[0-5]|[0-4][0-9])|1[0-9]'
        r'[0-9]|[1-9]?[0-9])|[a-z0-9-]*[a-z0-9]:(?:[\x01-\x08\x0b\x0c\x0e-\x1f\'
        r'x21-\x5a\x53-\x7f]|\\[\x01-\x09\x0b\x0c\x0e-\x7f])+)\])';
    final regex = RegExp(pattern);

    return value!.isNotEmpty && !regex.hasMatch(value)
        ? 'Enter a valid email address'
        : null;
  }

  static void showToast(String message, {ToastGravity gravity = ToastGravity.BOTTOM}) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: gravity,
      timeInSecForIosWeb: 1,
      backgroundColor: Colors.black,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }

  static Widget verticalSpace(value){
    return SizedBox(
      height: value.toDouble(),
    );
  }

  static Widget horizontalSpace(value){
    return SizedBox(
      width: value.toDouble(),
    );
  }

  static String hostImageUrl(String fileName){
     return '${Constants.primaryHostImageUrl}/$fileName';
  }

  static String hostAvatarUrl(String fileName){
    return '${Constants.primaryHostAvatarUrl}/$fileName';
  }

  static Future<void> saveBearerToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('authToken', token);
  }

  static Future<String?> getBearerToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('authToken');
  }

  static String currencyFormat(String amount) {
    final NumberFormat currencyFormatter = NumberFormat("#,##0.00");
    double parsedAmount = double.tryParse(amount) ?? 0.0;

    return currencyFormatter.format(parsedAmount);
  }

  static String removeHtmlTags(String? html) {
    if (html == null) {
      return '';
    }
    var parsedHtml = parse(html);
    return parsedHtml.body?.text ?? '';
  }

  static String userAvatar(User user) {
    return user.image?.isNotEmpty == true
        ? '${Constants.primaryHostAvatarUrl}/${user.image}'
        : user.providerImage?.isNotEmpty == true
        ? user.providerImage!
        : '${Constants.mainHostUrl}/assets/img/user-avatar.png';
  }

  static double averageReviewsRating(List<Review>? reviews) {
    if (reviews == null || reviews.isEmpty) {
      return 0.0;
    }

    int totalRating = reviews.fold(0, (sum, review) => sum + (review.rating as int) ?? 0);

    return totalRating / reviews.length;
  }
}