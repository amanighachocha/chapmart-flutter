import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:nextshop/Constants/colors.dart';
import 'package:nextshop/Utils/constants.dart';
import 'package:nextshop/View/Screens/Category/productCategory.dart';
import 'package:nextshop/View/Widgets/commonWidgets.dart';

import '../../../Repositories/categoryRepository.dart';
import '../../../Models/categoryModel.dart';
import '../../Widgets/searchBar.dart';

class AllCategories extends StatefulWidget {
  final bool? backIcon;
  const AllCategories({super.key, this.backIcon});

  @override
  State<AllCategories> createState() => _AllCategoriesState();
}

class _AllCategoriesState extends State<AllCategories> {
  final CategoryRepository categoryRepository = CategoryRepository();
  List<Category> products = [];
  bool isFavourite = false;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchParentCategories();
  }

  Future<void> _fetchParentCategories() async {
    setState(() {
      isLoading = true; // Show loader
    });

    try {
      List<Category> fetchedCategories = await categoryRepository.getParentCategories();
      setState(() {
        products = fetchedCategories;
        isLoading = false; // Hide loader
      });
    } catch (e) {
      print("Error fetching products: $e");
      setState(() {
        isLoading = false; // Hide loader even on failure
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScrollConfiguration(
        behavior: const ScrollBehavior(),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Column(
              children: [
                const SizedBox(height: 24),

                // Header Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    widget.backIcon == true
                        ? InkWell(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          color: lightGrey.value,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.arrow_back, color: grey3.value),
                      ),
                    )
                        : const SizedBox(width: 50),
                    Text(
                      "Categories",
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
                    const SizedBox(width: 40),
                  ],
                ),

                const SizedBox(height: 24),

                // Search Bar
                SearchBarField(
                  hintText: "Search",
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: SvgPicture.asset("assets/images/search.svg", height: 14, width: 14),
                  ),
                  suffixIcon: InkWell(
                    onTap: () => CommonWidgets().bottomSheetSelectCategories(context),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 14, bottom: 14),
                      child: SvgPicture.asset("assets/images/filter.svg", height: 13.09, width: 16),
                    ),
                  ),
                  headerText: '',
                  onChange: (String value) {
                    // Implement filtering logic if needed
                  },
                ),

                const SizedBox(height: 24),

                // Categories Grid
            Expanded(
              child: isLoading
                  ? Center(
                child: CircularProgressIndicator(), // Loader when fetching data
              )
                  : products.isEmpty
                  ? Center(
                child: Text(
                  "No categories available",
                  style: TextStyle(
                    fontSize: 16,
                    fontFamily: "Nunito Sans",
                    fontWeight: FontWeight.w600,
                    color: darkGrey.value,
                  ),
                ),
              )
                  : GridView.builder(
                padding: const EdgeInsets.only(bottom: 30),
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 100,
                  mainAxisExtent: 128,
                  crossAxisSpacing: 19,
                  mainAxisSpacing: 19,
                ),
                itemCount: products.length,
                itemBuilder: (BuildContext ctx, index) {
                  return InkWell(
                    onTap: () {
                      Get.to(() => ProductCategory(category: products[index]),
                          transition: Transition.rightToLeftWithFade);
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          height: 102,
                          width: 102,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: lightGrey.value,
                          ),
                          child: ClipOval(
                            child: CachedNetworkImage(
                              imageUrl:
                              "${Constants.primaryHostImageUrl}/${products[index].image}",
                              fit: BoxFit.cover,
                              height: double.infinity,
                              width: double.infinity,
                              placeholder: (context, url) => Center(
                                child: CircularProgressIndicator(),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 7),
                        Expanded(
                          child: Text(
                            products[index].name ?? "",
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 14,
                              fontFamily: "Nunito Sans",
                              fontWeight: FontWeight.w400,
                              color: darkGrey.value,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
