import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nextshop/Constants/colors.dart';
import 'package:nextshop/Controller/appControllers.dart';
import 'package:nextshop/View/Screens/AllCategories/allCategories.dart';
import 'package:nextshop/View/Screens/AllChats/allChats.dart';
import 'package:nextshop/View/Screens/MyOrders/myOrders.dart';
import 'package:nextshop/convex_bottom_bar.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Screens/HomeScreen/homeScreen.dart';
import '../Screens/MyProfile/myProfile.dart';
import '../Screens/WishList/wishList.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar>{
  // static var selectedIndex=0;
  AppController appController = AppController();
  static List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),
    AllCategories(),
    WishList(),
    AllChats(),
    // MyOrders(),
    // MyProfile(),
  ];
  void onTap(int i) {
    appController.selectedIndex.value = i;
    appController.bottomNavIndex.value = i;
    if (!mounted) return;
    setState(() {});
    print('i -> $i');
  }

  String? authAvatarUrl;

  Future<void> _getAuthAvatar() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      authAvatarUrl = prefs.getString('authAvatarUrl');
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _getAuthAvatar();
    bController.stream.listen((value) {
      onTap(value);
      if (!mounted) return;
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() =>  Scaffold(

        body: _widgetOptions.elementAt(appController.selectedIndex.value),
        bottomNavigationBar: ConvexAppBar(
          curveSize: 70,
          height: 45,
          key: appBarKey,
          items: [
            TabItem(
              activeIcon: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                    height: 22,
                    width: 22,
                    child: Image.asset("assets/images/Home (3).png")),
              ),
              fontFamily: "Nunito Sans",
              icon:Container(
                  height: 22,
                  width: 22,
                  child: Image.asset("assets/images/Home (1).png")),
              title: "Home",
            ),
            TabItem(
              activeIcon: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                    height: 22,
                    width: 22,
                    child: Image.asset("assets/images/Group 13 (1).png")),
              ),
              fontFamily: "Nunito Sans",
              icon: Container(
                  height: 22,
                  width: 22,
                  child: Image.asset("assets/images/Group 12 (1).png")),
              title: "Categories",
            ),
            TabItem(
                activeIcon: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                      height: 22,
                      width: 22,
                      child: Image.asset("assets/images/Heart(1).png")),
                ),
                fontFamily: "Nunito Sans",
                icon: Container(
                    height: 22,
                    width: 22,
                    child: Image.asset("assets/images/Heart.png")),
                title: "Wishlist"),
            TabItem(
                activeIcon: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                      height: 22,
                      width: 22,
                      child: Image.asset("assets/images/Messages.png")),
                ),
                fontFamily: "Nunito Sans",
                icon: Container(
                    height: 22,
                    width: 22,
                    child: Image.asset("assets/images/Messages.png")),
                title: "Chats"),
            TabItem(
                activeIcon: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                      height: 22,
                      width: 22,
                      child: Image.asset("assets/images/Group (5).png")),
                ),
                fontFamily: "Nunito Sans",
                icon: Container(
                    height: 22,
                    width: 22,
                    child: Image.asset("assets/images/Group (4).png")),
                title: "Orders"),
            TabItem(
                fontFamily: "Nunito Sans",
                activeIcon:  Container(
                  height: 40,
                  width: 40,
                  decoration:
                  BoxDecoration(shape: BoxShape.circle,

                      image: DecorationImage(
                          fit: BoxFit.fill,
                          image: AssetImage("assets/images/Profile.png",)
                      )
                  ),
                ),
                icon: Container(

                  decoration:
                  BoxDecoration(

                      shape: BoxShape.circle,
                      image: DecorationImage(
                          fit: BoxFit.fill,
                          image: NetworkImage(authAvatarUrl!),
                      )
                  ),
                )),
          ],
          backgroundColor: background.value,
          color: Color(0xff939393),
          activeColor: primaryColor.value,
          style: TabStyle.flip,
          initialActiveIndex: appController.bottomNavIndex.value,
          onTap: onTap,
          disableDefaultTabController: true,

        )

    ));


  }
}
