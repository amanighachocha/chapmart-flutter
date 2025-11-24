import 'package:cached_network_image/cached_network_image.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:nextshop/Controller/appControllers.dart';
import 'package:nextshop/View/Screens/AllCategories/allCategories.dart';
import 'package:nextshop/View/Screens/MyCart/myCart.dart';

import '../../../Constants/colors.dart';
class WishList extends StatefulWidget {
  const WishList({super.key});

  @override
  State<WishList> createState() => _WishListState();
}

class _WishListState extends State<WishList> {
  AppController appController =AppController();
  final List cartProducts=[

    {
      "image":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT5laaKFQVkYNK18_fXJd3x5Vol7Wa2bXnn2A&usqp=CAU",
      "name":"Lather Strips WatchMonitor LG 22”inc 4K 120Fps",
      "price":"\$ 169.99",
      "isCheck":true,
    },
    {
      "image":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSR_Get1WMW_yWOb_YmBC3yeb0GCtdnvsAQ8w&usqp=CAU",
      "name":"Perfume",
      "price":"\$ 19.99",
      "isCheck":false,
    },

    {
      "image":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTN2qqeMHmWoOGEr4zYQuHUYFkJ_rbpQIx-kQ&usqp=CAU",
      "name":"Nike Custom Shoes",
      "price":"\$ 390.99",
      "isCheck":true,
    },
    {
      "image":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTN2qqeMHmWoOGEr4zYQuHUYFkJ_rbpQIx-kQ&usqp=CAU",
      "name":"Nike Custom Shoes",
      "price":"\$ 189.99",
      "isCheck":true,
    },
    {
      "image":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRj6zt9xcubU1hgU_dXlpztjOtDtEbs4iv0-Q&usqp=CAU",
      "name":"Wireless Headphone",
      "price":"\$ 299.99",
      "isCheck":false,
    },


  ];
  @override
  Widget build(BuildContext context) {
    return


      Obx(
          ()=> Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0),
            child: Column(
              children: [
                SizedBox(
                  height: 24,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                 "hj"=="lkkk"?   InkWell(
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
                    ):SizedBox(width: 50,),
                    Text("Wishlist",
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 20,
                          fontFamily: "Nunito Sans",
                          fontWeight: FontWeight.w600,
                          color: darkGrey.value,
                        )),
                    SizedBox(
                      width: 40,
                    )
                  ],
                ),
                SizedBox(
                  height: 24,
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount:cartProducts.length ,
                    itemBuilder: (BuildContext context, int index) {
                      return     Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Container(
                          height: 104,
                          width: MediaQuery.of(context).size.width,
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12)
                              ,color: lightGrey.value
                          ),
                          child: Row(
                            children: [
                              SvgPicture.asset("assets/images/redheart.svg",height: 25.4,width: 24,),
                              SizedBox(width: 12,),
                              Container(
                                  height: 72,
                                  width: 72,
                                  clipBehavior: Clip.hardEdge,
                                  decoration: BoxDecoration(
                                      color: grey2.value,

                                      borderRadius: BorderRadius.circular(12)
                                  ),
                                  child:CachedNetworkImage(
                                    fit: BoxFit.fill,
                                    imageUrl: "${cartProducts[index]['image']}",
                                    // placeholder: (context, url) => CircularProgressIndicator(),
                                    errorWidget: (context, url, error) => Icon(Icons.error),
                                  ),
                                  // Image.asset("${cartProducts[index]['image']}",fit: BoxFit.fill,)

                              ),
                              SizedBox(width: 12,),
                              Expanded(
                                child: Container(

                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                          "${cartProducts[index]['name']}",
                                          textAlign : TextAlign.start,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style :TextStyle(
                                            fontSize : 12,
                                            fontFamily: "Nunito Sans",
                                            fontWeight  :FontWeight.w400,
                                            color :Color(0xff393F42),

                                          )),
                                      SizedBox(height: 6,),
                                      Text(
                                          "${cartProducts[index]['price']}",
                                          textAlign : TextAlign.center,
                                          style :TextStyle(
                                            fontSize : 14,
                                            fontFamily: "Nunito Sans",
                                            fontWeight  :FontWeight.w600,
                                            color :Color(0xff393F42),

                                          )),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(width:4,),

                              InkWell(
                                onTap: (){
                                  Get.to(()=>MyCart(),transition: Transition.rightToLeftWithFade);


                                },
                                child: Container(height: 32,
                                  padding: EdgeInsets.symmetric(horizontal: 10),
                                  decoration: BoxDecoration
                                    (
                                      color: primaryColor.value,
                                      borderRadius: BorderRadius.circular(4)
                                  )
                                  ,child:   Center(
                                    child: Text(
                                        "Move to cart",
                                        textAlign : TextAlign.center,
                                        style :TextStyle(
                                          fontSize : 12,
                                          fontFamily: "Nunito Sans",
                                          fontWeight  :FontWeight.w400,
                                          color :background.value,

                                        )),
                                  ),

                                ),
                              )

                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(
                  height: 24,
                ),
                InkWell(
                  onTap: (){

                    print(  appController.selectedIndex.value);
                    print(  'appController.selectedIndex.value');
                    appController.bottomNavIndex.value = 0;
                    appBarKey.currentState?.animateTo(0);
                    bController.sink.add(0);
                    setState(() { });
                  },
                  child: DottedBorder(
                    borderType: BorderType.RRect,

                    color: primaryColor.value,
                    strokeWidth: 1,

                    radius: Radius.circular(8),



                    child: ClipRect(
                      // clipBehavior: Clip.hardEdge,
                      // borderRadius: BorderRadius.all(Radius.circular(12)),

                      child: Container(
                        height: 56,
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          color: lightGrey.value
                        ),
                        child:
                        Row
                          (
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.add,color: primaryColor.value,size: 20,),
                            Text(" Add more items",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontFamily: "Nunito Sans",
                                  fontWeight: FontWeight.w600,
                                  color: primaryColor.value,
                                )),
                          ],
                        ),
                      ),
                    ),),
                ),
                SizedBox(
                  height: 34,
                ),





              ],
            ),
          ),
        ),
    ),
      );
  }
}
