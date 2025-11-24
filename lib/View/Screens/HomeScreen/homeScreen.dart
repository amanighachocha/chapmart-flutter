import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:nextshop/Models/bannerModel.dart';
import 'package:nextshop/Repositories/bannerRepository.dart';
import 'package:nextshop/Repositories/categoryRepository.dart';
import 'package:nextshop/Repositories/productRepository.dart';
import 'package:nextshop/Constants/colors.dart';
import 'package:nextshop/View/Screens/AllCategories/allCategories.dart';
import 'package:nextshop/View/Screens/Category/productCategory.dart';
import 'package:nextshop/View/Screens/Notification/notification.dart';
import 'package:nextshop/View/Screens/ProductDetail/productDetail.dart';

import 'package:nextshop/Controller/appControllers.dart';
import 'package:nextshop/Models/productModel.dart';
import 'package:nextshop/Utils/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../Models/categoryModel.dart';
import '../../../Services/authService.dart';
import '../../../Utils/utils.dart';
import '../../Widgets/commonWidgets.dart';
import '../../Widgets/searchBar.dart';
import '../MyCart/myCart.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isFavourite = false;

  int _currentPage = 0;

  PageController _pageController = PageController();

  final AuthService authService = AuthService();

  final ProductRepository productRepository = ProductRepository();

  final CategoryRepository categoryRepository = CategoryRepository();

  final BannerRepository bannerRepository = BannerRepository();

  late List<Category> products = [];

  List<Product> gridProducts = [];

  List<BannerModel> carouselItems = [];

  late final authFullName;

  late String accountBalance = '';

  @override
  void initState() {
    super.initState();
    authFullName = authService.getFullName() ?? '';
    _loadAccountBalance();
    _fetchSliders();
    _fetchRecentProducts();
    _fetchParentCategories();
  }

  Future<void> _fetchSliders() async {
    try {
      List<BannerModel> fetchedSliders = await bannerRepository.getSliders();

      setState(() {
        carouselItems = fetchedSliders;
      });
    } catch (e) {
      print("Error fetching banners: $e");
    }
  }

  Future<void> _loadAccountBalance() async {
    String balance = await _getAccountBalance();
    setState(() {
      accountBalance = balance; // Update state after fetching balance
    });
  }

  Future<void> _fetchRecentProducts() async {
    try {
      List<Product> fetchedProducts = await productRepository.getRecentProducts();

      setState(() {
        gridProducts = fetchedProducts;
      });
    } catch (e) {
      print("Error fetching recent products: $e");
    }
  }

  Future<String> _getAccountBalance() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String accountBalance = '${prefs.getString('authAccountBalance')} ${prefs.getString('authCurrency')}';
    return accountBalance;
  }// Assuming you store login status like this


    Future<void> _fetchParentCategories() async {
    try {
      List<Category> fetchedCategories = await categoryRepository.getParentCategories();
      setState(() {
        products = fetchedCategories;
      });
    } catch (e) {
      print("Error fetching parent categories: $e");
    }
  }

  AppController appController = AppController();

  @override
  Widget build(BuildContext context) {

    return Obx(() => Scaffold(
          backgroundColor: Color(0xffFFFFFF),
          body: ScrollConfiguration(
            behavior: ScrollBehavior(),
            child: SafeArea(
              child: Container(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18.0),
                  child:
                  Column(
                    children: [
                      SizedBox(
                        height: 10,
                      ),
                      Container(
                        height: 40,
                        width: MediaQuery.of(context).size.width,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Account Balance",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontFamily: "Nunito Sans",
                                      fontWeight: FontWeight.w400,
                                      color: grey2.value,
                                    )),
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/s3.png",
                                      height: 20,
                                      width: 15,
                                    ),
                                    Container(
                                      width: 160,
                                      child: Text("${accountBalance}",
                                          textAlign: TextAlign.center,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontFamily: "Nunito Sans",
                                            fontWeight: FontWeight.w600,
                                            color: darkGrey.value,
                                          )),
                                    ),

                                  ],
                                )
                              ],
                            ),
                            Row(
                              children: [
                                InkWell(
                                  onTap: (){
                                    Get.to(()=>NotificationScreen(
                                    ),transition: Transition.rightToLeftWithFade);
                                  },
                                  child: Container(
                                    height: 40,
                                    width: 40,
                                    decoration: BoxDecoration(color: lightGrey.value, shape: BoxShape.circle),
                                    child: Center(
                                        child: SvgPicture.asset(
                                      "assets/images/bell.svg",
                                      height: 16,
                                      width: 14.4,
                                    )),
                                  ),
                                ),
                                SizedBox(
                                  width: 8,
                                ),
                                InkWell(
                                  onTap: (){
                                    Get.to(()=>MyCart(
                                    ),transition: Transition.rightToLeftWithFade);
                                  },

                                  child: Container(
                                    height: 40,
                                    width: 40,
                                    decoration: BoxDecoration(color: lightGrey.value, shape: BoxShape.circle),
                                    child: Center(
                                        child: SvgPicture.asset(
                                      "assets/images/cart.svg",
                                      height: 16,
                                      width: 14.4,
                                    )),
                                  ),
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 24,
                      ),
                      SearchBarField(
                        hintText: "Search",
                        prefixIcon: Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: SvgPicture.asset(
                            "assets/images/search.svg",
                            height: 14,
                            width: 14,
                          ),
                        ),
                        suffixIcon: InkWell(
                          onTap: () {
                            CommonWidgets().bottomSheetSelectCategories(context);
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(top: 15, bottom: 15),
                            child: SvgPicture.asset(
                              "assets/images/filter.svg",
                              height: 13.09,
                              width: 16,
                            ),
                          ),
                        ),
                        headerText: '',

                        onChange: () {},
                      ),
                      SizedBox(
                        height: 24,
                      ),
                      Expanded(child:
                      Container(
                        height: Get.height  -225,
                        child: CustomScrollView(
                          slivers: [
                            SliverList(
                              delegate: SliverChildListDelegate(
                                [
                              Column(
                                children: [
                                  Container(
                                    height: 150,
                                    child: AnimatedSwitcher(
                                      duration: Duration(seconds: 1),
                                      child:
                                        PageView.builder(
                                          controller: _pageController,
                                          itemCount: carouselItems.length,
                                          onPageChanged: (index) {
                                            setState(() {
                                              _currentPage = index;
                                            });
                                          },
                                          itemBuilder: (context, index) {
                                            return ClipRRect(
                                              borderRadius: BorderRadius.circular(10),
                                              child: CachedNetworkImage(
                                                  imageUrl: '${Constants.primaryHostImageUrl}/${
                                                      carouselItems[_currentPage].image}',
                                                  key: ValueKey<int>(_currentPage),
                                                  fit: BoxFit.cover, // Ensure the image covers the full container
                                                  width: double.infinity,
                                                  height: double.infinity,
                                                  placeholder: (context, url) => Center(
                                                    child: CircularProgressIndicator(),
                                                  )
                                              ),
                                            );
                                          },
                                        ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 12,
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: List.generate(
                                      carouselItems.length,
                                          (index) => GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            _currentPage = index;
                                          });
                                        },
                                        child: Container(
                                          margin: EdgeInsets.symmetric(horizontal: 5),
                                          width: _currentPage == index ? 20 : 8,
                                          height: 8,
                                          decoration: BoxDecoration(
                                            color: _currentPage == index ? Color(0xffE68523) : Colors.grey,
                                            borderRadius: BorderRadius.circular(5),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                                ],
                              ),
                            ),
                            SliverList(
                              delegate: SliverChildListDelegate(
                                [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                          "Categories",
                                          textAlign : TextAlign.center,
                                          style :TextStyle(
                                            fontSize : 20,
                                            fontFamily: "Nunito Sans",
                                            fontWeight  :FontWeight.w600,
                                            color :darkGrey.value,

                                          )),
                                      InkWell(
                                        onTap: (){
                                          appController.selectedIndex.value=1;
                                          print( appController.selectedIndex.value);

                                          Get.to(()=>AllCategories(backIcon: true),transition: Transition.rightToLeftWithFade);
                                        },
                                        child: Text(
                                            "View All",
                                            textAlign : TextAlign.center,
                                            style :TextStyle(
                                              fontSize : 14,
                                              fontFamily: "Nunito Sans",
                                              fontWeight  :FontWeight.w400,
                                              color :primaryColor.value,

                                            )),
                                      ),

                                    ],
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Column(
                                    children: [
                                      Container(
                                        height: 100.76,
                                        width: MediaQuery.of(context).size.width,
                                        child: ListView.builder(
                                          padding: EdgeInsets.zero,
                                          itemCount: products.length,
                                          scrollDirection: Axis.horizontal,
                                          itemBuilder: (BuildContext context, int index) {
                                            return InkWell(
                                              onTap: (){
                                                Get.to(()=>ProductCategory(category: products[index]),transition: Transition.rightToLeftWithFade);
                                              },
                                              child: Padding(
                                                padding: index == 0 ? EdgeInsets.only(right: 12.0) : EdgeInsets.symmetric(horizontal: 12.0),
                                                child: Container(
                                                  width: 72,
                                                  child:
                                                  Column(
                                                    children: [
                                                      Container(
                                                        height: 72,
                                                        width: 72,
                                                        padding: EdgeInsets.all(8),
                                                        decoration: BoxDecoration(
                                                          shape: BoxShape.circle,
                                                          color: lightGrey.value,
                                                        ),
                                                        child: ClipOval(
                                                          child: CachedNetworkImage(
                                                              imageUrl: "${Constants.primaryHostImageUrl}/${products[index].image}",
                                                              fit: BoxFit.cover,
                                                              height: double.infinity,
                                                              width: double.infinity,
                                                              placeholder: (context, url) => Center(
                                                                child: CircularProgressIndicator(),
                                                              )
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        height: 12,
                                                      ),
                                                      Expanded(child: Text("${products[index].name}",
                                                          overflow: TextOverflow.ellipsis,
                                                          style: TextStyle(
                                                            fontSize: 13.5,
                                                            fontFamily: "Nunito Sans",
                                                            fontWeight: FontWeight.w400,
                                                            color: darkGrey.value,
                                                          )),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                      SizedBox(
                                        height: 24,
                                      ),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text("Featured",
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontSize: 20,
                                                fontFamily: "Nunito Sans",
                                                fontWeight: FontWeight.w600,
                                                color: darkGrey.value,
                                              )),

                                        ],
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 16,
                                  ),
                                ],
                              ),
                            ),
                            SliverPadding(
                              padding: EdgeInsets.only(bottom: 30.0), // Adjust the bottom padding as needed
                              sliver: SliverGrid(
                                gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                                  maxCrossAxisExtent: 290,
                                  mainAxisExtent: 220,
                                  crossAxisSpacing: 9,
                                  mainAxisSpacing: 9,
                                ),
                                delegate: SliverChildBuilderDelegate(
                                      (BuildContext ctx, index) {
                                    return InkWell(
                                      onTap: (){
                                        Get.to(()=>ProductDetail(
                                            product: gridProducts[index]),transition: Transition.rightToLeftWithFade);
                                      },
                                      child: Container(
                                        padding: EdgeInsets.zero,
                                        decoration: BoxDecoration(color: lightGrey.value, borderRadius: BorderRadius.circular(6)),
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Stack(
                                              children: [
                                                Container(
                                                    height: 112.5,
                                                    clipBehavior: Clip.hardEdge,
                                                    decoration: BoxDecoration(
                                                        borderRadius: BorderRadius.only(topRight: Radius.circular(6), topLeft: Radius.circular(6))),
                                                    child:Container(
                                                      width: double.infinity,
                                                      child: CachedNetworkImage(
                                                          imageUrl: "${Constants.primaryHostImageUrl}/${gridProducts[index].images![0].image}",
                                                          fit: BoxFit.fitWidth,
                                                          alignment: Alignment.topCenter,
                                                          placeholder: (context, url) => Center(
                                                            child: CircularProgressIndicator(),
                                                          )
                                                      ),
                                                    )),


                                                Positioned(
                                                    top: 10,
                                                    right: 10,
                                                    child: InkWell(
                                                      onTap: () {
                                                        authService.authFavours(gridProducts[index]) == false
                                                            ? gridProducts[index].isFavourite = true
                                                            : gridProducts[index].isFavourite =
                                                        false;
                                                        setState(() {});
                                                      },
                                                      child: Container(
                                                        width: 24,
                                                        height: 24.5,
                                                        clipBehavior: Clip.hardEdge,
                                                        decoration: BoxDecoration(shape: BoxShape.circle, color: Color(0xffFFFFFF)),
                                                        child: Center(
                                                          child: gridProducts![index].isFavourite == true
                                                              ? SvgPicture.asset("assets/images/redheart.svg")
                                                              : SvgPicture.asset("assets/images/Heart.svg"),
                                                        ),
                                                      ),
                                                    ))
                                              ],
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.all(13.0),
                                              child: Column(
                                                children: [
                                                  Row(
                                                    children: [
                                                      Flexible(
                                                        child: Text("${gridProducts?[index].name}",
                                                            maxLines: 1,
                                                            overflow: TextOverflow.ellipsis,
                                                            textAlign: TextAlign.center,
                                                            style: TextStyle(
                                                              fontSize: 12,
                                                              fontFamily: "Nunito Sans",
                                                              fontWeight: FontWeight.w400,
                                                              color: Color(0xff393F42),
                                                            )),
                                                      ),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      Text("${gridProducts[index].currency.code} ${Util.currencyFormat(gridProducts![index].price)}",
                                                          textAlign: TextAlign.center,
                                                          style: TextStyle(
                                                            fontSize: 14,
                                                            fontFamily: "Nunito Sans",
                                                            fontWeight: FontWeight.w600,
                                                            color: Color(0xff393F42),
                                                          )),
                                                    ],
                                                  ),
                                                  SizedBox(
                                                    height: 11,
                                                  ),
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    children: [
                                                      Expanded(
                                                        child: InkWell(
                                                          onTap: (){
                                                            Get.to(()=>MyCart(
                                                            ),transition: Transition.rightToLeftWithFade);
                                                          },
                                                          child: Container(
                                                            height: 31,
                                                            width: MediaQuery.of(context).size.width * 0.35,
                                                            decoration: BoxDecoration(color: primaryColor.value, borderRadius: BorderRadius.circular(4)),
                                                            child: Center(
                                                              child: Row(
                                                                mainAxisAlignment: MainAxisAlignment.center,
                                                                children: [
                                                                  Container(
                                                                      height: 112,
                                                                      child: SvgPicture.asset(
                                                                        "assets/images/Group 8.svg",
                                                                      )),
                                                                  SizedBox(
                                                                    width: 5,
                                                                  ),
                                                                  Text("Add to cart",
                                                                      textAlign: TextAlign.center,
                                                                      style: TextStyle(
                                                                        fontSize: 12,
                                                                        fontFamily: "Nunito Sans",
                                                                        fontWeight: FontWeight.w400,
                                                                        color: Color(0xffFFFFFF),
                                                                      )),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  )
                                                ],
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                  childCount: gridProducts.length,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      ),
                    ],
                  ),
                  ),
              ),
            ),
          ),
        ));
  }
}
