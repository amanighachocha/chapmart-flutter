import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cart/cart.dart';
import 'package:flutter_cart/flutter_cart.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:nextshop/Repositories/productRepository.dart';
import 'package:nextshop/Utils/constants.dart';
import 'package:nextshop/View/Screens/MyCart/myCart.dart';
import 'package:smooth_star_rating_null_safety/smooth_star_rating_null_safety.dart';

import '../../../Constants/colors.dart';
import '../../../Models/imageModel.dart';
import '../../../Models/productModel.dart';
import '../../../Utils/utils.dart';
import '../../Widgets/searchBar.dart';
class ProductDetail extends StatefulWidget {
  final Product product;

  const ProductDetail({super.key, required this.product});

  @override
  State<ProductDetail> createState() => _ProductDetailState();
}

class _ProductDetailState extends State<ProductDetail> {
  int count = 1;
  int _current = 0;
  bool isFav = false;

  bool isCartEmpty = true;

  late FlutterCart flutterCart;

  late Product currentProduct;
  List<String> images = [];

  final ProductRepository productRepository = ProductRepository();

  double rating = 4;

  @override
  void initState() {
    super.initState();
    currentProduct = widget.product;
    images = widget.product.images?.map((e) => e.image).toList() ?? [];
    _fetchSpecificProduct();
    _initializeCart();
  }

  void _initializeCart() async {
    var cart = FlutterCart();
    await cart.initializeCart(isPersistenceSupportEnabled: true);
    setState(() {
      flutterCart = cart;
    });
  }

  Future<void> _fetchSpecificProduct() async {
    try {
      Product fetchedProduct = await productRepository.getSpecificProduct(widget.product.id);
      setState(() {
        currentProduct = fetchedProduct;
        images = fetchedProduct.images?.map((e) => e.image).toList() ?? [];
      });
    } catch (e) {
      print("Error fetching product details: $e");
    }
  }


  void addToCart(Product product, int quantity) {
    // Create a CartItem object with the correct properties
    CartModel cartItem = CartModel(
      quantity: quantity,
      discount: double.tryParse(product.discount) ?? 0.0,
      productId: product.id.toString(),
      productName: product.name,
      variants: [
        ProductVariant(price: double.tryParse(product.price) ?? 0.0)
      ],
      productDetails: product.description ?? '',
      productMeta: product.toJson(),
    );

    // Add the item to the cart using flutterCart.addToCart() method
    flutterCart.addToCart(cartModel: cartItem);

    // Provide feedback with a SnackBar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("${flutterCart.total} added to cart!"),
        duration: Duration(seconds: 2),
      ),
    );

    // Refresh the UI
    setState(() {
       isCartEmpty = false;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverList(delegate: SliverChildListDelegate(
              [
                Column
                  (
                  children: [
                    SizedBox(
                      height: 24,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18.0),
                      child: Row(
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
                          Text("${currentProduct!.category!.name}",
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 20,
                                fontFamily: "Nunito Sans",
                                fontWeight: FontWeight.w600,
                                color: darkGrey.value,
                              )),
                          InkWell(
                            onTap: () {
                              Get.to(()=>MyCart(),transition: Transition.rightToLeftWithFade);
                            },
                            child: Container(
                                height: 40,
                                width: 40,
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                    color: lightGrey.value, shape: BoxShape.circle),
                                child: SvgPicture.asset("assets/images/cartblak.svg",)
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 12,
                    ),
                    Stack(
                      children: [/*
                        Container(
                            height: 400,
                            width: MediaQuery.of(context).size.width,
                            child:
                            Column(
                              children: [
                                SizedBox(height:132),
                                Image.network("${Constants.primaryHostImageUrl}/${widget.product.images?[0].image}")
                              ],
                            )
                        ),*/
                        Positioned(child: Column(
                          children: [
                            CarouselSlider(


                              options: CarouselOptions(height: 275.0,
                                viewportFraction: 1.0,
                                onPageChanged: (index, reason) {
                                  setState(() {
                                    _current = index;
                                    // print("${_current}");
                                  });
                                },


                              ),
                              items: images.map((i) {

                                return Builder(
                                  builder: (BuildContext context) {
                                    return Container(
                                        width: MediaQuery.of(context).size.width,
                                        margin: EdgeInsets.symmetric(horizontal: 5.0),
                                        decoration: BoxDecoration(
                                            color: Colors.transparent
                                        ),
                                        child: Center(
                                          child: Container(
                                            width: double.infinity, // Full width
                                            height: double.infinity, // Full height
                                            child: CachedNetworkImage(imageUrl:
                                              "${Constants.primaryHostImageUrl}/$i",
                                              fit: BoxFit.fitWidth,
                                              alignment: Alignment.center,
                                                placeholder: (context, url) => Center(
                                                  child: CircularProgressIndicator(),
                                                )
                                            ),
                                          ),
                                        )
                                    );
                                  },
                                );
                              }).toList(),
                            ),
                            Container(
                              height: 17,
                              padding: EdgeInsets.symmetric(horizontal: 5),

                              decoration: BoxDecoration(
                                  color: lightGrey.value,
                                  borderRadius: BorderRadius.circular(8)
                              ),
                              child: DotsIndicator(
                                reversed: false,
                                mainAxisAlignment: MainAxisAlignment.center,
                                dotsCount: images.length,
                                position: _current,
                                decorator: DotsDecorator(
                                  spacing: EdgeInsets.symmetric(horizontal: 2),

                                  size:  Size.square(5.0),
                                  color: grey3.value,
                                  activeSize:  Size(29.0, 5),
                                  activeColor:primaryColor.value,
                                  activeShape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10.0)),
                                ),
                              ),
                            ),
                            SizedBox(height: 20,),
                            Container(
                              height: 60,
                              padding: EdgeInsets.symmetric(horizontal: 50),
                              child: ListView.builder(
                                // padding: EdgeInsets.symmetric(horizontal: 80),
                                scrollDirection: Axis.horizontal,
                                itemCount: images.length,
                                itemBuilder: (BuildContext context, int index) {
                                  return  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                    child: Container(
                                      height: 50,
                                      width: 50,
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(8),
                                          border: Border.all(width: 0.5,color: grey2.value)
                                      ),
                                      child: CachedNetworkImage(
                                          imageUrl: "${Constants.primaryHostImageUrl}/${images[index]}",
                                          placeholder: (context, url) => Center(
                                            child: CircularProgressIndicator(),
                                          )
                                      ),

                                    ),
                                  );
                                },
                              ),
                            ),

                          ],
                        ))
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18.0),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: 24,
                                decoration: BoxDecoration(
                                    color: darkGrey.value,
                                    borderRadius: BorderRadius.circular(8)
                                ),
                                child: Center(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                    child: Text("Express Shipping",
                                        textAlign: TextAlign.center,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontFamily: "Nunito Sans",
                                          fontWeight: FontWeight.w400,
                                          color: background.value,
                                        )),
                                  ),
                                ),
                              ),
                              InkWell(
                                onTap: () {
                                  isFav==true?
                                  isFav=false:
                                  isFav=true;
                                  setState(() {

                                  });
                                },
                                child: Container(
                                    height: 40,
                                    width: 40,
                                    padding: EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                        color: lightGrey.value, shape: BoxShape.circle),
                                    child: Icon(isFav==true?Icons.favorite:Icons.favorite_border,color:isFav==true?primaryColor.value: grey3.value,)
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 24,),
                          Row(
                            children: [
                              Expanded(child:
                              Text("${currentProduct!.name}",
                                  textAlign: TextAlign.start,
                                  softWrap: true,
                                  style: TextStyle(
                                    fontSize: 25,
                                    fontFamily: "Nunito Sans",
                                    fontWeight: FontWeight.w400,
                                    color: darkGrey.value,
                                  )),
                              )
                            ],
                          ),
                          SizedBox(height: 24,),
                          currentProduct.reviews != null && currentProduct.reviews!.isNotEmpty
                              ?
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,

                            children: [
                              Row(
                                children: [
                                  Text("Reviews",
                                      textAlign: TextAlign.start,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontFamily: "Nunito Sans",
                                        fontWeight: FontWeight.w400,
                                        color: darkGrey.value,
                                      )),
                                  SizedBox(width: 6,)
                                  ,                           Text("(${currentProduct.reviews!.length})",
                                      textAlign: TextAlign.start,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontFamily: "Nunito Sans",
                                        fontWeight: FontWeight.w400,
                                        color: grey2.value,
                                      )),
                                ],
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.star,color:Color(0xffEDB539),size: 18,),
                                  SizedBox(width: 6,)
                                  ,                           Text("${Util.averageReviewsRating(currentProduct.reviews)} / 5.0",
                                      textAlign: TextAlign.start,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontFamily: "Nunito Sans",
                                        fontWeight: FontWeight.w400,
                                        color: grey2.value,
                                      )),
                                ],
                              ),
                            ],
                          )
                              : SizedBox.shrink(),

                          currentProduct.description != null && currentProduct.description!.isNotEmpty
                              ? Column(
                            children: [
                              SizedBox(height: 24),
                              Container(
                                padding: EdgeInsets.zero,
                                margin: EdgeInsets.zero,
                                child: Text(
                                  Util.removeHtmlTags(currentProduct.description!),
                                  textAlign: TextAlign.start,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontFamily: "Nunito Sans",
                                    fontWeight: FontWeight.w400,
                                    color: grey3.value,
                                  ),
                                ),
                              ),
                              SizedBox(height: 24),
                            ],
                          )
                              : SizedBox.shrink(),

                          Row(
                            children: [
                              Text("${currentProduct.currency.code} ${Util.currencyFormat(currentProduct.price)}",
                                  textAlign: TextAlign.start,

                                  style: TextStyle(
                                    fontSize: 25,
                                    fontFamily: "Nunito Sans",
                                    fontWeight: FontWeight.w600,
                                    color: darkGrey.value,
                                  )),
                            ],
                          ),
                          SizedBox(height: 24,),
                          currentProduct.reviews != null && currentProduct.reviews!.isNotEmpty
                              ? Row(
                            children: [
                              Text(
                                "Recent Reviews",
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                  fontSize: 20,
                                  fontFamily: "Nunito Sans",
                                  fontWeight: FontWeight.w600,
                                  color: darkGrey.value,
                                ),
                              ),
                            ],
                          )
                              : SizedBox.shrink(),
                          SizedBox(height: 16,),



                        ],
                      ),

                    ),


                  ],
                ),

              ]
            )),




            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 18),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                      (context, index) => Padding(
                    padding: const EdgeInsets.only(bottom: 18.0),
                    child: Container(
                      width: MediaQuery.of(context).size.width,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 32,
                            width: 32,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: lightGrey.value,
                            ),
                            child: ClipOval(
                              child: Image.network(
                                Util.userAvatar(currentProduct.reviews![index].user),
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    Icon(Icons.person, color: Colors.grey),
                              ),
                            ),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start, // Align content left
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '${currentProduct.reviews?[index].user.firstName} ${currentProduct.reviews?[index].user.lastName}' ?? "Unknown User",
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontFamily: "Nunito Sans",
                                            fontWeight: FontWeight.w400,
                                            color: darkGrey.value,
                                          ),
                                        ),
                                        Text(
                                          "Verified Buyer",
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontFamily: "Nunito Sans",
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xff27C19F),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SmoothStarRating(
                                      allowHalfRating: false,
                                      onRatingChanged: (v) {
                                        setState(() {
                                          rating = v;
                                        });
                                      },
                                      starCount: 5,
                                      rating: double.tryParse(currentProduct.reviews?[index].rating ?? "0") ?? 0.0,
                                      size: 20.0,
                                      filledIconData: Icons.star,
                                      halfFilledIconData: Icons.star_border,
                                      color: Color(0xffEDB539),
                                      borderColor: grey2.value,
                                      spacing: 0.0,
                                    ),
                                  ],
                                ),
                                SizedBox(height: 12),
                                Text(
                                  currentProduct.reviews?[index].review ?? "",
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontFamily: "Nunito Sans",
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black.withOpacity(0.60),
                                  ),
                                ),
                                SizedBox(height: 12),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  childCount: currentProduct.reviews?.length ?? 0, // Fix childCount placement
                ),
              ),
            ),
            SliverList(delegate: SliverChildListDelegate(
                [
                  Column
                    (
                    children: [

                      Container(
                        height: 100,
                        width: MediaQuery.of(context).size.width,
                        padding: EdgeInsets.symmetric(horizontal: 23,vertical: 0),
                        decoration: BoxDecoration(
                            color: background.value,
                            boxShadow: [
                              BoxShadow(
                                  blurRadius: 10,
                                  spreadRadius: 0,
                                  color: Color(0xff000000).withOpacity(0.05)
                              )
                            ]


                        ),
                        child: Row(
                          children: [
                            Container(
                              height: 36,
                              width: 92,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: lightGrey.value
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  InkWell(
                                    onTap:(){
                                      if(count>1){
                                        count--;
                                      }

                                      setState(() {

                                      });
                                    }
                                    ,
                                    child: Container(
                                      height: 20,
                                      width: 20,
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(4),
                                          border: Border.all(width: 1,color: primaryColor.value),
                                          color: background.value
                                      ),
                                      child: Center(
                                        child: Icon(
                                          CupertinoIcons.minus,size: 10,color: primaryColor.value,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Text("$count",
                                      textAlign: TextAlign.start,

                                      style: TextStyle(
                                        fontSize: 16,
                                        fontFamily: "Nunito Sans",
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xff000000),
                                      )),
                                  InkWell(
                                    onTap: (){
                                      if(count>=1){
                                        count++;
                                        setState(() {

                                        });
                                      }
                                    },
                                    child: Container(
                                      height: 20,
                                      width: 20,
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(4),
                                          border: Border.all(width: 1,color: primaryColor.value),
                                          color: primaryColor.value
                                      ),
                                      child: Center(
                                        child: Icon(
                                          CupertinoIcons.add,size: 10,color: background.value,
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                            SizedBox(width: 32,),
                            Expanded(
                              child: InkWell(
                                onTap: (){
                                  addToCart(currentProduct, count);

                                },
                                child: Container(
                                  height: 48,
                                  width: MediaQuery.of(context).size.width*0.35,
                                  decoration: BoxDecoration(
                                      color: primaryColor.value,
                                      borderRadius: BorderRadius.circular(8)
                                  ),
                                  child: Center(
                                    child: Row(
                                      mainAxisAlignment:MainAxisAlignment.center,
                                      children: [
                                        Container(
                                            height:70,
                                            width: 20,
                                            child: SvgPicture.asset("assets/images/Group 8.svg",)),
                                        SizedBox(width: 5,),
                                        Text(
                                            "Add to cart",
                                            textAlign : TextAlign.center,
                                            style :TextStyle(
                                              fontSize : 16,
                                              fontFamily: "Nunito Sans",
                                              fontWeight  :FontWeight.w600,
                                              color :Color(0xffFFFFFF),

                                            )),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Row(
                              children: isCartEmpty
                                  ? [SizedBox(width: 32)]
                                  : [
                                SizedBox(width: 32),
                                Expanded(
                                  child: InkWell(
                                    onTap: () {
                                      // Your checkout logic here
                                    },
                                    child: Container(
                                      height: 48,
                                      decoration: BoxDecoration(
                                        color: primaryColor.value,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Center(
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            SizedBox(
                                              height: 20,
                                              width: 20,
                                              child: SvgPicture.asset("assets/images/Group 8.svg"),
                                            ),
                                            SizedBox(width: 5),
                                            Text(
                                              "Checkout",
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontFamily: "Nunito Sans",
                                                fontWeight: FontWeight.w600,
                                                color: Colors.white,
                                              ),
                                            ),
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

                ]
            ))

          ],
        ),
      ),
    );
  }
}
