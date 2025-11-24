/*
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nextshop/Controller/appControllers.dart';
import 'package:nextshop/View/Screens/AllCategories/allCategories.dart';
import 'package:nextshop/View/Screens/OrderDetail/orderDetail.dart';
import 'package:nextshop/View/Widgets/customButton/custombutton.dart';

import '../../../Constants/colors.dart';
import '../CompleteOrderDetail/completeOrderDetail.dart';
import '../ProductDetail/productDetail.dart';
class MyOrders extends StatefulWidget {
   final bool? backIcon;
   MyOrders({
    this.backIcon
 ,super.key});

  @override
  State<MyOrders> createState() => _MyOrdersState();
}

class _MyOrdersState extends State<MyOrders> {
  final AppController appController=AppController();
  final List processingOrders=[

    {
      "orderId":"Order ID: 56281",
      "image":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT5laaKFQVkYNK18_fXJd3x5Vol7Wa2bXnn2A&usqp=CAU",
      "name":"Lather Strips WatchMonitor LG 22”inc 4K 120Fps",
      "price":"\$ 169.99",
      "itemCount":"1 Item",
      "status":"Waiting",
      "paymentStatus":"Cash on delivery"

    },
    {
      "orderId":"Order ID: 16780",

      "image":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSR_Get1WMW_yWOb_YmBC3yeb0GCtdnvsAQ8w&usqp=CAU",
      "name":"Perfume",
      "price":"\$ 169.99",
      "itemCount":"1 Item",
      "status":"Shipping",
      "paymentStatus":"Paid through card"

    },



  ];
  @override
  Widget build(BuildContext context) {
    //return Text("Orders");
    
    return Obx(() => Scaffold(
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
                 widget.backIcon==true?  InkWell(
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
                  ):SizedBox(height: 40,width: 40,),
                  Text("My Orders",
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: (){
                      appController.ordersIndexTabs.value=0;
                    },
                    child: Container(
                      height: 30,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [
                          Text("Processing",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: "Nunito Sans",
                                fontWeight: FontWeight.w400,
                                color:appController.ordersIndexTabs.value==0?darkGrey.value:grey2.value,
                              )),
                          appController.ordersIndexTabs.value==0? Container(
                            height: 2,
                            width: 75,
                            decoration: BoxDecoration(
                                color: primaryColor.value
                            ),
                          ):SizedBox(height: 0,width: 0,)
                        ],
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: (){
                      appController.ordersIndexTabs.value=1;
                    },
                    child: Container(
                      height: 30,

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [
                          Text("Completed",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: "Nunito Sans",
                                fontWeight: FontWeight.w400,
                                color:appController.ordersIndexTabs.value==1?darkGrey.value:grey2.value,
                              )),
                          appController.ordersIndexTabs.value==1? Container(
                            height: 2,
                            width: 75,
                            decoration: BoxDecoration(
                                color: primaryColor.value
                            ),
                          ):SizedBox(height: 0,width: 0,)
                        ],
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: (){
                      appController.ordersIndexTabs.value=2;
                    },
                    child: Container(
                      height: 30,

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Cancelled",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: "Nunito Sans",
                                fontWeight: FontWeight.w400,
                                color:appController.ordersIndexTabs.value==2?darkGrey.value:grey2.value,
                              )),
                          appController.ordersIndexTabs.value==2? Container(
                            height: 2,
                            width: 75,
                            decoration: BoxDecoration(
                                color: primaryColor.value
                            ),
                          ):SizedBox(height: 0,width: 0,)
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 24,
              ),


              Visibility(
                visible: appController.ordersIndexTabs.value==0?true:false,
                child:  Expanded(child: processingOrders.length<1?emptyOrderList(): processingOrder()),),
              Visibility(
                visible: appController.ordersIndexTabs.value==1?true:false,
                child:  Expanded(child:processingOrders.length<1?emptyOrderList():  completedOrder()),),
              Visibility(
                visible: appController.ordersIndexTabs.value==2?true:false,
                child:  Expanded(child:processingOrders.length<1?emptyOrderList():  cancelOrder()),),

              processingOrders.length <=1?SizedBox(height: 0,width: 0,):   Column(
               children: [
                 SizedBox(
                   height: 24,
                 ),
                 InkWell(
                   onTap: (){
                     Get.to(()=>AllCategories(backIcon: true),transition: Transition.rightToLeftWithFade);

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
                           color: lightGrey.value,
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
             )

            ],
          ),
        ),
      ),
    ));
  }
  
  Widget processingOrder(){
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount:processingOrders.length ,
            itemBuilder: (BuildContext context, int index) {
              return     InkWell(

                onTap: (){
                  Get.to(()=>OrderDetail(orderId: processingOrders[index]["orderId"]),transition: Transition.rightToLeftWithFade);

                },
                child: Padding(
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

                        Container(
                            height: 72,
                            width: 72,
                            clipBehavior: Clip.hardEdge,
                            decoration: BoxDecoration(
                                color: grey2.value,

                                borderRadius: BorderRadius.circular(12)
                            ),
                            child:
                            CachedNetworkImage(
                            fit: BoxFit.fill,
                              imageUrl: "${processingOrders[index]['image']}",
                              // placeholder: (context, url) => CircularProgressIndicator(),
                              errorWidget: (context, url, error) => Icon(Icons.error),
                            ),

                            // Image.asset("${processingOrders[index]['image']}",fit: BoxFit.fill,)

                        ),
                        SizedBox(width: 12,),
                        Expanded(
                          child: Container(

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                        "${processingOrders[index]['orderId']}",
                                        textAlign : TextAlign.start,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style :TextStyle(
                                          fontSize : 12,
                                          fontFamily: "Nunito Sans",
                                          fontWeight  :FontWeight.w400,
                                          color :grey3.value,

                                        )),
                                    Text(
                                        "${processingOrders[index]['paymentStatus']}",                                        textAlign : TextAlign.start,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style :TextStyle(
                                          fontSize : 12,
                                          fontFamily: "Nunito Sans",
                                          fontWeight  :FontWeight.w400,
                                          color :grey3.value,

                                        )),
                                  ],
                                ),
                                SizedBox(height: 6,),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      width: 100,
                                      child: Text(
                                          "${processingOrders[index]['name']}",
                                          textAlign : TextAlign.start,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style :TextStyle(
                                            fontSize : 14,
                                            fontFamily: "Nunito Sans",
                                            fontWeight  :FontWeight.w700,
                                            color :darkGrey.value,

                                          )),
                                    ),
                                    Text(
                                        "${processingOrders[index]['price']}",
                                        textAlign : TextAlign.start,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style :TextStyle(
                                          fontSize : 14,
                                          fontFamily: "Nunito Sans",
                                          fontWeight  :FontWeight.w700,
                                          color :darkGrey.value,

                                        )),
                                  ],
                                ),
                                SizedBox(height: 6,),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                        "${processingOrders[index]['itemCount']}",
                                        textAlign : TextAlign.center,
                                        style :TextStyle(
                                          fontSize : 12,
                                          fontFamily: "Nunito Sans",
                                          fontWeight  :FontWeight.w400,
                                          color :grey3.value,

                                        )),
                                    Text(
                                        "${processingOrders[index]['status']}",
                                        textAlign : TextAlign.center,
                                        style :TextStyle(
                                          fontSize : 12,
                                          fontFamily: "Nunito Sans",
                                          fontWeight  :FontWeight.w400,
                                          color :processingOrders[index]['status']=="Waiting"?primaryColor.value:Color(0xff21BB4C),

                                        )),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width:4,),



                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        )

      ],
    );
  }
  Widget cancelOrder(){
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount:processingOrders.length ,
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

                      Container(
                          height: 72,
                          width: 72,
                          clipBehavior: Clip.hardEdge,
                          decoration: BoxDecoration(
                              color: grey2.value,

                              borderRadius: BorderRadius.circular(12)
                          ),
                          child:  CachedNetworkImage(
                            fit: BoxFit.fill,
                            imageUrl: "${processingOrders[index]['image']}",
                            // placeholder: (context, url) => CircularProgressIndicator(),
                            errorWidget: (context, url, error) => Icon(Icons.error),
                          ),),
                      SizedBox(width: 12,),
                      Expanded(
                        child: Container(

                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                  "${processingOrders[index]['orderId']}",
                                  textAlign : TextAlign.start,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style :TextStyle(
                                    fontSize : 12,
                                    fontFamily: "Nunito Sans",
                                    fontWeight  :FontWeight.w400,
                                    color :grey3.value,

                                  )),
                              SizedBox(height: 6,),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    width: 100,
                                    child: Text(
                                        "${processingOrders[index]['name']}",
                                        textAlign : TextAlign.start,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style :TextStyle(
                                          fontSize : 14,
                                          fontFamily: "Nunito Sans",
                                          fontWeight  :FontWeight.w700,
                                          color :darkGrey.value,

                                        )),
                                  ),
                                  Text(
                                      "${processingOrders[index]['price']}",
                                      textAlign : TextAlign.start,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style :TextStyle(
                                        fontSize : 14,
                                        fontFamily: "Nunito Sans",
                                        fontWeight  :FontWeight.w700,
                                        color :darkGrey.value,

                                      )),
                                ],
                              ),
                              SizedBox(height: 6,),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                      "${processingOrders[index]['itemCount']}",
                                      textAlign : TextAlign.center,
                                      style :TextStyle(
                                        fontSize : 12,
                                        fontFamily: "Nunito Sans",
                                        fontWeight  :FontWeight.w400,
                                        color :grey3.value,

                                      )),
                                  Text(
                                      "Cancelled",
                                      textAlign : TextAlign.center,
                                      style :TextStyle(
                                        fontSize : 12,
                                        fontFamily: "Nunito Sans",
                                        fontWeight  :FontWeight.w400,
                                        color :primaryColor.value,

                                      )),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width:4,),



                    ],
                  ),
                ),
              );
            },
          ),
        ),

      ],
    );
  }
  Widget completedOrder(){
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount:processingOrders.length ,
            itemBuilder: (BuildContext context, int index) {
              return     InkWell(

                onTap: (){
                  Get.to(()=>CompletedOrderDetail(orderId: 'Order ID #56281',),transition: Transition.rightToLeftWithFade);

                },
                child: Padding(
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

                        Container(
                            height: 72,
                            width: 72,
                            clipBehavior: Clip.hardEdge,
                            decoration: BoxDecoration(
                                color: grey2.value,

                                borderRadius: BorderRadius.circular(12)
                            ),
                            child: CachedNetworkImage(
                              fit: BoxFit.fill,
                              imageUrl: "${processingOrders[index]['image']}",
                              // placeholder: (context, url) => CircularProgressIndicator(),
                              errorWidget: (context, url, error) => Icon(Icons.error),
                            ),),
                        SizedBox(width: 12,),
                        Expanded(
                          child: Container(

                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                        "${processingOrders[index]['orderId']}",
                                        textAlign : TextAlign.start,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style :TextStyle(
                                          fontSize : 12,
                                          fontFamily: "Nunito Sans",
                                          fontWeight  :FontWeight.w400,
                                          color :grey3.value,

                                        )),
                                    SizedBox(height: 6,),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          width: 100,
                                          child: Text(
                                              "${processingOrders[index]['name']}",
                                              textAlign : TextAlign.start,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style :TextStyle(
                                                fontSize : 14,
                                                fontFamily: "Nunito Sans",
                                                fontWeight  :FontWeight.w700,
                                                color :darkGrey.value,

                                              )),
                                        ),

                                      ],
                                    ),
                                    SizedBox(height: 6,),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                            "${processingOrders[index]['itemCount']}",
                                            textAlign : TextAlign.center,
                                            style :TextStyle(
                                              fontSize : 12,
                                              fontFamily: "Nunito Sans",
                                              fontWeight  :FontWeight.w400,
                                              color :grey3.value,

                                            )),

                                      ],
                                    ),
                                  ],
                                ),
                                InkWell(
                                  onTap: (){
                                    Get.to(()=>ProductDetail(product: null,),transition: Transition.rightToLeftWithFade);
                                  },
                                  child: Container(
                                    height: 32,
                                    width: 81,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(4),
                                        color: primaryColor.value
                                    ),
                                    child:  Center(
                                      child: Text("Re-order",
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
                                )
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width:4,),



                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),

      ],
    );
  }
  Widget emptyOrderList(){

    return Expanded(child: Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,

      children: [
        SizedBox(height: 30,),
        Column(
          children: [
            Container(
              height: 140,
              width: 140,
              padding: EdgeInsets.all(35),
              decoration: BoxDecoration(
                  color: lightGrey.value,
                  shape: BoxShape.circle
              ),
              child: Image.asset("assets/images/cart.png"),
            ),
            SizedBox(height: 24,),
            Text("No Orders",
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 20,
                  fontFamily: "Nunito Sans",
                  fontWeight: FontWeight.w600,
                  color: darkGrey.value,
                )),
            SizedBox(height: 24,),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 36.0),
              child: Text("You have no orders yet. Explore and order according to your wish.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontFamily: "Nunito Sans",
                    fontWeight: FontWeight.w400,
                    color: darkGrey.value,
                  )),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 38.0),
          child: CustomButton(
            title: "Go to home & explore",
          ),
        )

      ],
    ));
  }
  
}*/
