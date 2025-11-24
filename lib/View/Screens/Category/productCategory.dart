import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:nextshop/Models/subcategoryModel.dart';
import 'package:nextshop/Services/authService.dart';
import 'package:nextshop/View/Screens/ProductDetail/productDetail.dart';

import '../../../Constants/colors.dart';
import '../../../Models/categoryModel.dart';
import '../../../Models/productModel.dart';
import '../../../Repositories/categoryRepository.dart';
import '../../../Repositories/productRepository.dart';
import '../../../Utils/constants.dart';
import '../../../Utils/utils.dart';
import '../../Widgets/commonWidgets.dart';
import '../../Widgets/searchBar.dart';

class ProductCategory extends StatefulWidget {
  final Category category;

  const ProductCategory({super.key, required this.category});

  @override
  State<ProductCategory> createState() => _CategoryState();
}


class _CategoryState extends State<ProductCategory> {
  var selectedIndex = 0;
  late List<Subcategory> tabs;

  final CategoryRepository categoryRepository = CategoryRepository();
  final ProductRepository productRepository = ProductRepository();
  final AuthService authService = AuthService();

  List<Product> gridProducts = [];
  List<Product> gridProducts1 = [];
  List<Product> gridProducts2 = [];
  bool isLoading = true; // State to track loading

  @override
  void initState() {
    super.initState();
    _fetchCategoryProducts();
    tabs = widget.category.subcategories != null
        ? widget.category.subcategories!
        : [];
  }

  Future<void> _fetchCategoryProducts([int categoryId = 0]) async {
    try {
      List<Product> fetchedProducts;

      if (categoryId == 0) {
        fetchedProducts = await productRepository.getParentCategoryProducts(widget.category.id);
      } else {
        fetchedProducts = await productRepository.getCategoryProducts(categoryId);
      }

      setState(() {
        gridProducts = fetchedProducts;
        isLoading = false; // Set loading to false after fetching data
      });
    } catch (e) {
      print("Error fetching category products: $e");
      setState(() {
        isLoading = false; // Stop loading even if there’s an error
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0),
          child: Column(
            children: [
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                          color: lightGrey.value, shape: BoxShape.circle),
                      child: Icon(
                        Icons.arrow_back,
                        color: grey3.value,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      "${widget.category.name}",
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 20,
                        fontFamily: "Nunito Sans",
                        fontWeight: FontWeight.w600,
                        color: darkGrey.value,
                      ),
                    ),
                  ),
                  SizedBox(width: 40)
                ],
              ),
              SizedBox(height: 24),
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
                    )),
                headerText: '',
                onChange: () {},
              ),
              SizedBox(height: 24),
              Container(
                height: 35,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: tabs.length,
                  itemBuilder: (BuildContext context, int index) {
                    return InkWell(
                      onTap: () {
                        selectedIndex = index;
                        _fetchCategoryProducts(tabs[selectedIndex].id);
                        setState(() {});
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: Container(
                          height: 32,
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                              color: selectedIndex == index
                                  ? primaryColor.value
                                  : lightGrey.value,
                              borderRadius: BorderRadius.circular(6)),
                          child: Center(
                            child: Text(
                              "${tabs[index].name}",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14,
                                fontFamily: "Nunito Sans",
                                fontWeight: FontWeight.w400,
                                color: selectedIndex == index
                                    ? background.value
                                    : grey3.value,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "New arrivals",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      fontFamily: "Nunito Sans",
                      fontWeight: FontWeight.w600,
                      color: darkGrey.value,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              // Display loading indicator if products are loading
              isLoading
                  ? Center(
                child: CircularProgressIndicator(),
              )
                  : Expanded(
                child: GridView.builder(
                  padding: EdgeInsets.only(bottom: 30),
                  gridDelegate:
                  SliverGridDelegateWithFixedCrossAxisCount(
                    mainAxisExtent: 255,
                    crossAxisCount: 2,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                  ),
                  itemBuilder: (BuildContext context, int index) {
                    return InkWell(
                      onTap: () {
                        Get.to(() => ProductDetail(
                          product: gridProducts[index],
                        ), transition: Transition.rightToLeftWithFade);
                      },
                      child: Padding(
                        padding: EdgeInsets.only(top: 0.0),
                        child: Container(
                          decoration: BoxDecoration(
                              color: lightGrey.value,
                              borderRadius: BorderRadius.circular(6)),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Stack(
                                children: [
                                  Container(
                                    height: 190.5,
                                    clipBehavior: Clip.hardEdge,
                                    decoration: BoxDecoration(
                                        borderRadius:
                                        BorderRadius.only(
                                            topRight:
                                            Radius.circular(
                                                6),
                                            topLeft:
                                            Radius.circular(
                                                6))),
                                    child: SizedBox(
                                      width: double.infinity,
                                      child: CachedNetworkImage(
                                        fit: BoxFit.cover,
                                        imageUrl: gridProducts[index]
                                            .images
                                            ?.isNotEmpty ==
                                            true
                                            ? "${Constants.primaryHostImageUrl}/${gridProducts[index].images![0].image}"
                                            : "assets/images/img-placeholder.png",
                                        placeholder:
                                            (context, url) =>
                                            Center(
                                              child:
                                              CircularProgressIndicator(),
                                            ),
                                        errorWidget:
                                            (context, url, error) =>
                                            Icon(Icons.error,
                                                color:
                                                Colors.red),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 10,
                                    right: 10,
                                    child: InkWell(
                                      onTap: () {
                                        authService.authFavours(
                                            gridProducts[index]) ==
                                            false
                                            ? gridProducts[index]
                                            .isFavourite = true
                                            : gridProducts[index]
                                            .isFavourite = false;
                                        setState(() {});
                                      },
                                      child: Container(
                                        width: 24,
                                        height: 24,
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Color(0xffFFFFFF)),
                                        child: Center(
                                          child: gridProducts[index]
                                              .isFavourite ==
                                              true
                                              ? SvgPicture.asset(
                                              "assets/images/redheart.svg")
                                              : SvgPicture.asset(
                                              "assets/images/Heart.svg"),
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.all(13.0),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Flexible(
                                          child: Text(
                                            "${gridProducts[index].name}",
                                            maxLines: 1,
                                            overflow:
                                            TextOverflow.ellipsis,
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontFamily: "Nunito Sans",
                                              fontWeight:
                                              FontWeight.w400,
                                              color: Color(0xff393F42),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Text(
                                          "${gridProducts[index].currency.code} ${Util.currencyFormat(gridProducts[index].price)}",
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontFamily: "Nunito Sans",
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xff393F42),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                  itemCount: gridProducts.length,
                ),
              ),
            ],
          ),
        ),
      ),
    ));
  }
}

