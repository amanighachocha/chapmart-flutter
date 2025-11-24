
import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../convex_bottom_bar.dart';

GlobalKey<ConvexAppBarState> appBarKey = GlobalKey<ConvexAppBarState>();

var bController= StreamController<int>.broadcast();
class AppController extends GetxController {
  var isVisible = false.obs;
  var selectedIndex=0.obs;
  var selectedIndexTabs=0.obs;
  var ordersIndexTabs=0.obs;
  var showOnBoarding2=true.obs;
  var bottomNavIndex = 0.obs;
  var paymentmethod=true.obs;
  var cryptolist=false.obs;
  var scanPay=false.obs;
  var review=false.obs;
  var payWithCash=false.obs;
  var isPayWithCard=false.obs;

  var countryName="".obs;
  var countryemojy="".obs;


  var account=true.obs;
  var chatting=false.obs;
  var sales=true.obs;
  var offers=true.obs;
  var promotional=false.obs;
  var purchases=true.obs;


  var debitCard=true.obs;
  var visaCard=true.obs;
  var masterCard=false.obs;
  var paypal=false.obs;
  var applePay=false.obs;
  var gPay=false.obs;
  var blockchain=false.obs;

  var AllResults=true.obs;
  var Consumer=false.obs;
  var EarphoneHeadphone=false.obs;
  var bluetooth=false.obs;
  var smartWatches=false.obs;
  var luxuryWatches=false.obs;
  var samsung=false.obs;
  var laptops=false.obs;
  var menShoe=false.obs;
  var womenJewellery=false.obs;

  var freeShipping=false.obs;
  var plus=false.obs;
  var pkr800=false.obs;
  var sale=false.obs;
  var electronics=false.obs;
  var smartGadges=false.obs;
  var watchesC=false.obs;
  var appleC=false.obs;
  var sumSangC=false.obs;
  var rolex=false.obs;
  var luxuryWatcheC=false.obs;











}
