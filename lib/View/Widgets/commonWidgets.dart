
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';

import 'package:nextshop/View/Widgets/searchBar.dart';

import '../../Constants/colors.dart';
import '../../Controller/appControllers.dart';
import '../Screens/TraceOrder/traceOrder.dart';
import 'bottomNavBar.dart';
import 'customButton/custombutton.dart';

class CommonWidgets {
  final appController = Get.find<AppController>();
  final List filters = [
    {"name": "All Results", "isCheck": true},
    {"name": "Consumer Electronics", "isCheck": true},
    {"name": "Earphone & Headphone", "isCheck":false},
    {"name": "Bluetooth", "isCheck": false},
    {"name": "Smart Watches", "isCheck": false},
    {"name": "Luxury Watches", "isCheck": false},
    {"name": "Samsung", "isCheck": true},
    {"name": "Laptops", "isCheck": false},
    {"name": "Men Shoe", "isCheck": false},
    {"name": "Women Jewellery", "isCheck":false},

  ].obs;


  TextEditingController amountController = new TextEditingController();
  var amountErrBox = ''.obs;


  paymentSuccessBottomSheet(BuildContext context) {
    return showModalBottomSheet(

      backgroundColor: Colors.transparent,

      // clipBehavior: Clip.hardEdge,

      // shape: OutlineInputBorder(
      //
      //     // borderSide: BorderSide(color: background.value),
      //     borderRadius: BorderRadius.only(
      //         topRight: Radius.circular(23), topLeft: Radius.circular(23))),
      isDismissible: true,
      isScrollControlled: true,
      context: context,
      builder: (BuildContext context) {
        return Container(
          padding: EdgeInsets.only(right: 16,left: 16,bottom: 18,top: 24),
          decoration: BoxDecoration(
              color: Colors.transparent
          ),
          child: Container(
            height: 560,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 7,
                  width: 105,
                  decoration: BoxDecoration(
                      color: Color(0xffF1F1F1),
                      borderRadius: BorderRadius.circular(100)
                  ),
                ),

                Container(
                    height: 545,
                    decoration: BoxDecoration(
                        color: Color(0xffFFFFFF),
                        borderRadius: BorderRadius.circular(16)

                    ),
                    child: Padding(
                      padding:
                      const EdgeInsets.symmetric(horizontal: 18.0,),
                      child: SingleChildScrollView(
                          child: Column(
                            children: [
                              SizedBox(height: 10,),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(width: 30,),
                                  Text("Payment",
                                      textAlign: TextAlign.start,

                                      style: TextStyle(
                                        fontSize: 20,
                                        fontFamily: "Nunito Sans",
                                        fontWeight: FontWeight.w600,
                                        color: darkGrey.value,
                                      )),
                                  InkWell(
                                      onTap: (){
                                        Navigator.pop(context);
                                      },
                                      child: Icon(Icons.clear,color: darkGrey.value,))
                                ],
                              ),
                              SizedBox(
                                height: 40,
                              ),


                              Container(
                                  height: 123,
                                  width: 138,

                                  child: Image.asset("assets/images/Frame.png")),
                              SizedBox(height: 24,),
                              Text("Payment Successful",
                                  textAlign: TextAlign.start,

                                  style: TextStyle(
                                    fontSize: 20,
                                    fontFamily: "Nunito Sans",
                                    fontWeight: FontWeight.w700,
                                    color: darkGrey.value,
                                  )),
                              SizedBox(height: 24,),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 38.0),
                                child: Text("Your payment has been received, you will get notification for your order state.",
                                    textAlign: TextAlign.center,

                                    style: TextStyle(
                                      fontSize: 16,
                                      fontFamily: "Nunito Sans",
                                      fontWeight: FontWeight.w400,
                                      color: grey3.value,
                                    )),
                              ),
                              SizedBox(height: 24,),
                              CustomButton(
                                onTap: (){
                                  Navigator.pop(context);
                                  Get.to(()=>Traceorder(),transition: Transition.rightToLeftWithFade);
                                },
                                title: 'Trace my order',

                              ),
                              SizedBox(height: 16,),
                              InkWell(
                                onTap: (){
                                  Get.offAll(BottomNavBar());
                                },
                                child: Container(
                                  height: 56,
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                      color: lightGrey.value,
                                      borderRadius: BorderRadius.circular(8)
                                  ),child: Center(
                                  child: Text("Continue shopping",

                                      style: TextStyle(
                                          fontSize: 16,
                                          fontFamily: "Nunito Sans",
                                          fontWeight: FontWeight.w600,
                                          color:darkGrey.value
                                      )),
                                ),
                                ),
                              ),
                              SizedBox(height: 24,),



                            ],
                          )
                      ),
                    )),
              ],
            ),
          ),
        );
      },
    );
  }

  bottomSheetSelectCategories(BuildContext context) {
    return showModalBottomSheet(
      backgroundColor: Colors.transparent ,

      clipBehavior: Clip.hardEdge,
      shape: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.transparent),
          borderRadius: BorderRadius.only(
              topRight: Radius.circular(23), topLeft: Radius.circular(23))),
      isDismissible: true,
      isScrollControlled: true,
      context: context,
      builder: (BuildContext context) {
        return

          Obx(() =>  Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0,vertical: 18),
            child: Container(
              height: MediaQuery.of(context).size.height*0.85,
              child: Column(
                children: [
                  Container(
                    height: 5,
                    width: 115,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: Color(0xffF1F1F1)),
                  ),
                  SizedBox(height: 7,),
                  Container(

                      height: MediaQuery.of(context).size.height*0.83,
                      decoration: BoxDecoration(
                          color: Color(0xffFFFFFF),
                          borderRadius: BorderRadius.circular(16)

                      ),
                      child: Padding(
                        padding:
                        const EdgeInsets.symmetric(horizontal: 18.0, vertical: 8),
                        child: SingleChildScrollView(
                          child: Column(
                            children: [

                              SizedBox(
                                height: 16,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    width: 16,
                                  ),
                                  Text("Filters",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontFamily: "Nunito Sans",
                                        fontWeight: FontWeight.w600,
                                        color: darkGrey.value,
                                      )),
                                  InkWell(
                                      onTap: () {
                                        Navigator.pop(context);
                                      },
                                      child: Icon(
                                        Icons.clear,
                                        color: darkGrey.value,
                                      ))
                                ],
                              ),
                              SizedBox(
                                height: 42,
                              ),
                              Column(
                                children: [
                                  Row(
                                    children: [
                                      Text("Delivery options",
                                          textAlign: TextAlign.start,
                                          style: TextStyle(
                                            fontSize: 20,
                                            fontFamily: "Nunito Sans",
                                            fontWeight: FontWeight.w600,
                                            color: darkGrey.value,
                                          )),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 12,
                                  ),
                                  Row(
                                    children: [
                                      Wrap(
                                        children: [
                                          Padding(
                                            padding: EdgeInsets.only(
                                                right: 4, left: 0, bottom: 4, top: 4),
                                            child: InkWell(
                                              onTap: (){
                                                appController.freeShipping.value==false?
                                                    appController.freeShipping.value=true:
                                                    appController.freeShipping.value=false;

                                              },
                                              child: Container(
                                                height: 32,
                                                padding:
                                                EdgeInsets.symmetric(horizontal: 12),
                                                decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.circular(6),
                                                    color: appController.freeShipping.value==true?primaryColor.value: lightGrey.value),
                                                child: Center(
                                                  child: Text("Free Shipping",
                                                      textAlign: TextAlign.center,
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                        fontFamily: "Nunito Sans",
                                                        fontWeight: FontWeight.w400,
                                                        color: appController.freeShipping.value==true?background.value: grey3.value,
                                                      )),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.all(4),
                                            child: InkWell(
                                              onTap: (){
                                                appController.plus.value==false?
                                                appController.plus.value=true:
                                                appController.plus.value=false;

                                              },
                                              child: Container(
                                                height: 32,
                                                padding:
                                                EdgeInsets.symmetric(horizontal: 12),
                                                decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.circular(6),
                                                    color: appController.plus.value==true?primaryColor.value: lightGrey.value),
                                                child: Center(
                                                  child: Text("Plus",
                                                      textAlign: TextAlign.center,
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                        fontFamily: "Nunito Sans",
                                                        fontWeight: FontWeight.w400,
                                                        color: appController.plus.value==true?background.value: grey3.value,
                                                      )),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 24,
                                  ),
                                  Divider(
                                    height: 1.0,
                                    color: lightGrey.value,
                                    thickness: 1.0,
                                  ),
                                  SizedBox(
                                    height: 24,
                                  ),
                                  Row(
                                    children: [
                                      Text("Deals",
                                          textAlign: TextAlign.start,
                                          style: TextStyle(
                                            fontSize: 20,
                                            fontFamily: "Nunito Sans",
                                            fontWeight: FontWeight.w600,
                                            color: darkGrey.value,
                                          )),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 12,
                                  ),
                                  Row(
                                    children: [
                                      Wrap(
                                        children: [
                                          Padding(
                                            padding: EdgeInsets.only(
                                                right: 4, left: 0, bottom: 4, top: 4),
                                            child: Row(
                                              children: [
                                                InkWell(
                                                  onTap: (){
                                                    appController.pkr800.value==false?
                                                    appController.pkr800.value=true:
                                                    appController.pkr800.value=false;

                                                  },
                                                  child: Container(
                                                    height: 32,
                                                    padding: EdgeInsets.symmetric(
                                                        horizontal: 12),
                                                    decoration: BoxDecoration(
                                                        borderRadius:
                                                        BorderRadius.circular(6),
                                                        color: appController.pkr800.value==true?primaryColor.value: lightGrey.value),
                                                    child: Center(
                                                      child: Text("PKR800 Off",
                                                          textAlign: TextAlign.center,
                                                          style: TextStyle(
                                                            fontSize: 14,
                                                            fontFamily: "Nunito Sans",
                                                            fontWeight: FontWeight.w400,
                                                            color: appController.pkr800.value==true?background.value: grey3.value,
                                                          )),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.all(4),
                                            child: Row(
                                              children: [
                                                InkWell(
                                                  onTap: (){
                                                    appController.sale.value==false?
                                                    appController.sale.value=true:
                                                    appController.sale.value=false;

                                                  },
                                                  child: Container(
                                                    height: 32,
                                                    padding: EdgeInsets.symmetric(
                                                        horizontal: 12),
                                                    decoration: BoxDecoration(
                                                        borderRadius:
                                                        BorderRadius.circular(6),
                                                        color: appController.sale.value==true?primaryColor.value: lightGrey.value),
                                                    child: Center(
                                                      child: Text("Sale",
                                                          textAlign: TextAlign.center,
                                                          style: TextStyle(
                                                            fontSize: 14,
                                                            fontFamily: "Nunito Sans",
                                                            fontWeight: FontWeight.w400,
                                                            color: appController.sale.value==true?background.value: grey3.value,
                                                          )),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 24,
                                  ),
                                  Divider(
                                    height: 1.0,
                                    color: lightGrey.value,
                                    thickness: 1.0,
                                  ),
                                  SizedBox(
                                    height: 24,
                                  ),
                                  Row(
                                    children: [
                                      Text("Category",
                                          textAlign: TextAlign.start,
                                          style: TextStyle(
                                            fontSize: 20,
                                            fontFamily: "Nunito Sans",
                                            fontWeight: FontWeight.w600,
                                            color: darkGrey.value,
                                          )),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 12,
                                  ),
                                  Container(
                                    width: MediaQuery.of(context).size.width,
                                    child: Wrap(

                                      // clipBehavior: Clip.hardEdge,
                                      // runSpacing: 0.0,
                                      // direction: Axis.horizontal,
                                      runAlignment: WrapAlignment.start,
                                      crossAxisAlignment: WrapCrossAlignment.start,


                                      children: [

                                        Padding(
                                          padding: EdgeInsets.only(
                                              right: 8, left: 0, bottom: 4, top: 4),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              InkWell(
                                                onTap: (){
                                                  appController.electronics.value==false?
                                                  appController.electronics.value=true:
                                                  appController.electronics.value=false;

                                                },
                                                child: Container(
                                                  height: 32,
                                                  padding: EdgeInsets.symmetric(horizontal: 12),
                                                  decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(6),
                                                      color: appController.electronics.value==true?primaryColor.value: lightGrey.value),
                                                  child: Center(
                                                    child: Text("Electronics",
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                          fontSize: 14,
                                                          fontFamily: "Nunito Sans",
                                                          fontWeight: FontWeight.w400,
                                                          color: appController.electronics.value==true?background.value: grey3.value,
                                                        )),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsets.only(
                                              right: 8, left: 0, bottom: 4, top: 4),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              InkWell(
                                                onTap: (){
                                                  appController.smartWatches.value==false?
                                                  appController.smartWatches.value=true:
                                                  appController.smartWatches.value=false;

                                                },
                                                child: Container(
                                                  height: 32,
                                                  padding:
                                                  EdgeInsets.symmetric(horizontal: 12),
                                                  decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(6),
                                                      color: appController.smartWatches.value==true?primaryColor.value: lightGrey.value),
                                                  child: Center(
                                                    child: Text("Smart Gadgets",
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                          fontSize: 14,
                                                          fontFamily: "Nunito Sans",
                                                          fontWeight: FontWeight.w400,
                                                          color: appController.smartWatches.value==true?background.value: grey3.value,
                                                        )),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsets.only(
                                              right: 8, left: 0, bottom: 4, top: 4),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              InkWell(
                                                onTap: (){
                                                  appController.watchesC.value==false?
                                                  appController.watchesC.value=true:
                                                  appController.watchesC.value=false;

                                                },
                                                child: Container(
                                                  height: 32,
                                                  padding:
                                                  EdgeInsets.symmetric(horizontal: 12),
                                                  decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(6),
                                                      color: appController.watchesC.value==true?primaryColor.value: lightGrey.value),
                                                  child: Center(
                                                    child: Text("Watches",
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                          fontSize: 14,
                                                          fontFamily: "Nunito Sans",
                                                          fontWeight: FontWeight.w400,
                                                          color: appController.watchesC.value==true?background.value: grey3.value,
                                                        )),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsets.only(
                                              right: 8, left: 0, bottom: 4, top: 4),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              InkWell(
                                                onTap: (){
                                                  appController.appleC.value==false?
                                                  appController.appleC.value=true:
                                                  appController.appleC.value=false;

                                                },
                                                child: Container(
                                                  height: 32,
                                                  padding:
                                                  EdgeInsets.symmetric(horizontal: 12),
                                                  decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(6),
                                                      color: appController.appleC.value==true?primaryColor.value: lightGrey.value),
                                                  child: Center(

                                                    child: Text("Apple",
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                          fontSize: 14,
                                                          fontFamily: "Nunito Sans",
                                                          fontWeight: FontWeight.w400,
                                                          color: appController.appleC.value==true?background.value: grey3.value,
                                                        )),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsets.only(
                                              right: 8, left: 0, bottom: 4, top: 4),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              InkWell(
                                                onTap: (){
                                                  appController.sumSangC.value==false?
                                                  appController.sumSangC.value=true:
                                                  appController.sumSangC.value=false;

                                                },
                                                child: Container(
                                                  height: 32,
                                                  padding:
                                                  EdgeInsets.symmetric(horizontal: 12),
                                                  decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(6),
                                                      color: appController.sumSangC.value==true?primaryColor.value: lightGrey.value),
                                                  child: Center(
                                                    child: Text("Samsung",
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                          fontSize: 14,
                                                          fontFamily: "Nunito Sans",
                                                          fontWeight: FontWeight.w400,
                                                          color: appController.sumSangC.value==true?background.value: grey3.value,
                                                        )),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsets.only(
                                              right: 8, left: 0, bottom: 4, top: 4),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              InkWell(
                                                onTap: (){
                                                  appController.rolex.value==false?
                                                  appController.rolex.value=true:
                                                  appController.rolex.value=false;

                                                },
                                                child: Container(
                                                  height: 32,
                                                  padding:
                                                  EdgeInsets.symmetric(horizontal: 12),
                                                  decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(6),
                                                      color: appController.rolex.value==true?primaryColor.value: lightGrey.value),
                                                  child: Center(
                                                    child: Text("Rolex",
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                          fontSize: 14,
                                                          fontFamily: "Nunito Sans",
                                                          fontWeight: FontWeight.w400,
                                                          color: appController.rolex.value==true?background.value: grey3.value,
                                                        )),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsets.only(
                                              right: 8, left: 0, bottom: 4, top: 4),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              InkWell(
                                                onTap: (){
                                                  appController.
                                                  luxuryWatcheC.value==false?
                                                  appController.luxuryWatcheC.value=true:
                                                  appController.luxuryWatcheC.value=false;

                                                },
                                                child: Container(
                                                  height: 32,
                                                  padding:
                                                  EdgeInsets.symmetric(horizontal: 12),
                                                  decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(6),
                                                      color: appController.luxuryWatcheC.value==true?primaryColor.value: lightGrey.value),
                                                  child: Center(
                                                    child: Text("Luxury Watches",
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                          fontSize: 14,
                                                          fontFamily: "Nunito Sans",
                                                          fontWeight: FontWeight.w400,
                                                          color: appController.luxuryWatcheC.value==true?background.value: grey3.value,
                                                        )),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    height: 4,
                                  ),
                                  Row(
                                    children: [
                                      InkWell(
                                        onTap: (){
                                          // Navigator.push(context, MaterialPageRoute(builder: (context)=>BottomSheet()));
                                          bottomSheetSelectFiles(context);

                                        },
                                        child: Container(
                                          height: 32,
                                          width: 130,
                                          decoration: BoxDecoration(
                                              color: primaryColor.value,
                                              borderRadius: BorderRadius.circular(6)),
                                          child: Center(
                                            child: Text("See More...",
                                                textAlign: TextAlign.start,
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  fontFamily: "Nunito Sans",
                                                  fontWeight: FontWeight.w400,
                                                  color: background.value,
                                                )),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 24,
                                  ),
                                  Divider(
                                    height: 1.0,
                                    color: lightGrey.value,
                                    thickness: 1.0,
                                  ),
                                  SizedBox(
                                    height: 24,
                                  ),
                                  Row(
                                    children: [
                                      Text("Price",
                                          textAlign: TextAlign.start,
                                          style: TextStyle(
                                            fontSize: 20,
                                            fontFamily: "Nunito Sans",
                                            fontWeight: FontWeight.w600,
                                            color: darkGrey.value,
                                          )),
                                    ],
                                  ),
                                  SizedBox(height: 16,),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: SearchBarField(
                                          textController: TextEditingController(),
                                          hintText: "Min",

                                          suffixIcon: Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Container(
                                                height: 28,
                                                width: 28,
                                                decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.circular(6),
                                                    color: lightGrey.value),
                                                child: Center(
                                                  child: Padding(
                                                    padding: const EdgeInsets.all(0.0),
                                                    child: Text("\$",
                                                        textAlign: TextAlign.start,
                                                        style: TextStyle(
                                                          fontSize: 16,
                                                          fontFamily: "Nunito Sans",
                                                          fontWeight: FontWeight.w600,
                                                          color: darkGrey.value,
                                                        )),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          headerText: '',

                                          onChange: (value) {},
                                          inputType: TextInputType.number,
                                        ),
                                      ),
                                      SizedBox(width: 16,),
                                      Expanded(
                                        child: SearchBarField(
                                          hintText: "Max",
                                          suffixIcon: Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Container(
                                                height: 28,
                                                width: 28,
                                                decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.circular(6),
                                                    color: lightGrey.value),
                                                child: Center(
                                                  child: Padding(
                                                    padding: const EdgeInsets.all(0.0),
                                                    child: Text("\$",
                                                        textAlign: TextAlign.start,
                                                        style: TextStyle(
                                                          fontSize: 16,
                                                          fontFamily: "Nunito Sans",
                                                          fontWeight: FontWeight.w600,
                                                          color: darkGrey.value,
                                                        )),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          headerText: '',

                                          onChange: () {},
                                          inputType: TextInputType.number,

                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 24,
                                  ),
                                  Divider(
                                    height: 1.0,
                                    color: lightGrey.value,
                                    thickness: 1.0,
                                  ),
                                  SizedBox(
                                    height: 24,
                                  ),
                                  Row(
                                    children: [
                                      Text("Reviews",
                                          textAlign: TextAlign.start,
                                          style: TextStyle(
                                            fontSize: 20,
                                            fontFamily: "Nunito Sans",
                                            fontWeight: FontWeight.w600,
                                            color: darkGrey.value,
                                          )),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 16,
                                  ),
                                  Row(
                                    children: [
                                      Container(
                                        height: 32,
                                        width: 172,
                                        padding: EdgeInsets.symmetric(vertical: 3,horizontal: 12),
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(6),
                                            color: lightGrey.value
                                        ),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                Icon(Icons.star,color: Color(0xffEDB539),size: 20),
                                                Icon(Icons.star,color: Color(0xffEDB539),size: 20),
                                                Icon(Icons.star,color: Color(0xffEDB539),size: 20),
                                                Icon(Icons.star,color: Color(0xffEDB539),size: 20),



                                              ],
                                            ),
                                            Text("& Above",
                                                textAlign: TextAlign.start,
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  fontFamily: "Nunito Sans",
                                                  fontWeight: FontWeight.w400,
                                                  color: grey3.value,
                                                )),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 24,

                                  ),
                                  Row(
                                    children: [
                                      InkWell(
                                        onTap:(){
                                          Navigator.pop(context);
                                        }
                                        ,
                                        child: Container(
                                          height: 56,
                                          width: 134,
                                          decoration: BoxDecoration(
                                              color: lightGrey.value,
                                              borderRadius: BorderRadius.circular(8)

                                          ),
                                          child:  Center(
                                            child: Text("Reset",
                                                textAlign: TextAlign.start,
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontFamily: "Nunito Sans",
                                                  fontWeight: FontWeight.w600,
                                                  color: darkGrey.value,
                                                )),
                                          ),

                                        ),
                                      ),
                                      SizedBox(
                                        width: 16,
                                      ),
                                      Expanded(
                                        child: InkWell(


                                          onTap:(){
                                            Navigator.pop(context);


                                            // bottomSheetSelectFiles(context);
                                          },
                                          child: Container(
                                            height: 56,
                                            decoration: BoxDecoration(
                                                color: primaryColor.value,
                                                borderRadius: BorderRadius.circular(8)

                                            ),
                                            child:  Center(
                                              child: Text("Show all 120 results",
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontSize: 16,
                                                    fontFamily: "Nunito Sans",
                                                    fontWeight: FontWeight.w600,
                                                    color: lightGrey.value,
                                                  )),
                                            ),

                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                  SizedBox(
                                    width: 32,
                                  )
                                ],
                              ),
                            ],
                          ),
                        ),
                      )),
                ],
              ),
            ),
          ));

      },
    );
  }
     bottomSheetSelectFiles(BuildContext context) {
    return showModalBottomSheet(
      backgroundColor: Colors.transparent,

      clipBehavior: Clip.hardEdge,
      shape: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.transparent),
          borderRadius: BorderRadius.only(
              topRight: Radius.circular(23), topLeft: Radius.circular(23))),
      isDismissible: true,
      isScrollControlled: true,
      context: context,
      builder: (BuildContext context) {
        return


          Obx(

              ()=>
             Container(
            height: MediaQuery.of(context).size.height*0.905,
            padding: EdgeInsets.symmetric(horizontal: 18,vertical: 18),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6.0),
              child: Column(
                children: [
                  Container(
                    height: 5,
                    width: 115,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: Color(0xffF1F1F1)),
                  ),
                  SizedBox(height: 7,),
                  Expanded(
                    child: Container(
                        // height: MediaQuery.of(context).size.height*0.836,
                        decoration: BoxDecoration(
                          color: Color(0xffFFFFFF),
                          borderRadius: BorderRadius.circular(16)


                        ),
                        child: Padding(
                          padding:
                          const EdgeInsets.symmetric(horizontal: 18.0, vertical: 8),
                          child: Column(
                            children: [

                              SizedBox(
                                height: 16,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  InkWell(
                                      onTap: () {
                                        Navigator.pop(context);
                                      },
                                      child: Icon(
                                        Icons.arrow_back,
                                        color: darkGrey.value,
                                      )),
                                  Text("Select Categories",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontFamily: "Nunito Sans",
                                        fontWeight: FontWeight.w600,
                                        color: darkGrey.value,
                                      )),
                                  InkWell(
                                      onTap: () {
                                        Navigator.pop(context);

                                        Navigator.pop(context);
                                      },
                                      child: Icon(
                                        Icons.clear,
                                        color: darkGrey.value,
                                      ))
                                ],
                              ),
                              SizedBox(
                                height: 42,
                              ),
                             Expanded(
                               child: SingleChildScrollView(
                                 child: Container(
                                   child: Column(
                                     children: [
                                       Padding(
                                         padding: const EdgeInsets.symmetric(vertical: 6.0),
                                         child: InkWell(onTap: (){
                                           appController.Consumer.value==false?
                                           appController.Consumer.value=true:
                                               appController.Consumer.value=false;



                                         },
                                           child: Container(
                                             height: 56,
                                             width: MediaQuery.of(context).size.width,
                                             padding: EdgeInsets.symmetric(horizontal: 14),
                                             decoration: BoxDecoration(
                                                 borderRadius: BorderRadius.circular(6),
                                                 color: lightGrey.value
                                             ),
                                             child: Row(
                                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                               children: [
                                                 Text(
                                                     "All Results",
                                                     textAlign : TextAlign.center,
                                                     style :TextStyle(
                                                       fontSize : 16,
                                                       fontFamily: "Nunito Sans",
                                                       fontWeight  :FontWeight.w400,
                                                       color :   appController.Consumer.value==false?grey2.value:darkGrey.value,

                                                     )),
                                                 appController.Consumer.value==false?SizedBox(height: 0,width: 0,):   Icon(Icons.check,color: primaryColor.value,)
                                               ],
                                             ),
                                           ),
                                         ),
                                       ),
                                       Padding(
                                         padding: const EdgeInsets.symmetric(vertical: 6.0),
                                         child: InkWell(onTap: (){
                                           appController.Consumer.value==false?
                                           appController.Consumer.value=true:
                                           appController.Consumer.value=false;



                                         },
                                           child: Container(
                                             height: 56,
                                             width: MediaQuery.of(context).size.width,
                                             padding: EdgeInsets.symmetric(horizontal: 14),
                                             decoration: BoxDecoration(
                                                 borderRadius: BorderRadius.circular(6),
                                                 color: lightGrey.value
                                             ),
                                             child: Row(
                                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                               children: [
                                                 Text(
                                                     "Consumer Electronics",
                                                     textAlign : TextAlign.center,
                                                     style :TextStyle(
                                                       fontSize : 16,
                                                       fontFamily: "Nunito Sans",
                                                       fontWeight  :FontWeight.w400,
                                                       color :   appController.Consumer.value==false?grey2.value:darkGrey.value,

                                                     )),
                                                 appController.Consumer.value==false?SizedBox(height: 0,width: 0,):   Icon(Icons.check,color: primaryColor.value,)
                                               ],
                                             ),
                                           ),
                                         ),
                                       ),
                                       Padding(
                                         padding: const EdgeInsets.symmetric(vertical: 6.0),
                                         child: InkWell(onTap: (){
                                           appController.EarphoneHeadphone.value==false?
                                           appController.EarphoneHeadphone.value=true:
                                           appController.EarphoneHeadphone.value=false;
                                           },
                                           child: Container(
                                             height: 56,
                                             width: MediaQuery.of(context).size.width,
                                             padding: EdgeInsets.symmetric(horizontal: 14),
                                             decoration: BoxDecoration(
                                                 borderRadius: BorderRadius.circular(6),
                                                 color: lightGrey.value
                                             ),
                                             child: Row(
                                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                               children: [
                                                 Text(
                                                     "Earphone & Headphone",
                                                     textAlign : TextAlign.center,
                                                     style :TextStyle(
                                                       fontSize : 16,
                                                       fontFamily: "Nunito Sans",
                                                       fontWeight  :FontWeight.w400,
                                                       color :   appController.EarphoneHeadphone.value==false?grey2.value:darkGrey.value,

                                                     )),
                                                 appController.EarphoneHeadphone.value==false?SizedBox(height: 0,width: 0,):   Icon(Icons.check,color: primaryColor.value,)
                                               ],
                                             ),
                                           ),
                                         ),
                                       ),
                                       Padding(
                                         padding: const EdgeInsets.symmetric(vertical: 6.0),
                                         child: InkWell(onTap: (){
                                           appController.bluetooth.value==false?
                                           appController.bluetooth.value=true:
                                           appController.bluetooth.value=false;



                                         },
                                           child: Container(
                                             height: 56,
                                             width: MediaQuery.of(context).size.width,
                                             padding: EdgeInsets.symmetric(horizontal: 14),
                                             decoration: BoxDecoration(
                                                 borderRadius: BorderRadius.circular(6),
                                                 color: lightGrey.value
                                             ),
                                             child: Row(
                                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                               children: [
                                                 Text(
                                                     "Bluetooth",
                                                     textAlign : TextAlign.center,
                                                     style :TextStyle(
                                                       fontSize : 16,
                                                       fontFamily: "Nunito Sans",
                                                       fontWeight  :FontWeight.w400,
                                                       color :   appController.bluetooth.value==false?grey2.value:darkGrey.value,

                                                     )),
                                                 appController.bluetooth.value==false?SizedBox(height: 0,width: 0,):   Icon(Icons.check,color: primaryColor.value,)
                                               ],
                                             ),
                                           ),
                                         ),
                                       ),
                                       Padding(
                                         padding: const EdgeInsets.symmetric(vertical: 6.0),
                                         child: InkWell(onTap: (){
                                           appController.smartWatches.value==false?
                                           appController.smartWatches.value=true:
                                           appController.smartWatches.value=false;



                                         },
                                           child: Container(
                                             height: 56,
                                             width: MediaQuery.of(context).size.width,
                                             padding: EdgeInsets.symmetric(horizontal: 14),
                                             decoration: BoxDecoration(
                                                 borderRadius: BorderRadius.circular(6),
                                                 color: lightGrey.value
                                             ),
                                             child: Row(
                                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                               children: [
                                                 Text(
                                                     "Smart Watches",
                                                     textAlign : TextAlign.center,
                                                     style :TextStyle(
                                                       fontSize : 16,
                                                       fontFamily: "Nunito Sans",
                                                       fontWeight  :FontWeight.w400,
                                                       color :   appController.smartWatches.value==false?grey2.value:darkGrey.value,

                                                     )),
                                                 appController.smartWatches.value==false?SizedBox(height: 0,width: 0,):   Icon(Icons.check,color: primaryColor.value,)
                                               ],
                                             ),
                                           ),
                                         ),
                                       ),
                                       Padding(
                                         padding: const EdgeInsets.symmetric(vertical: 6.0),
                                         child: InkWell(onTap: (){
                                           appController.luxuryWatches.value==false?
                                           appController.luxuryWatches.value=true:
                                           appController.luxuryWatches.value=false;



                                         },
                                           child: Container(
                                             height: 56,
                                             width: MediaQuery.of(context).size.width,
                                             padding: EdgeInsets.symmetric(horizontal: 14),
                                             decoration: BoxDecoration(
                                                 borderRadius: BorderRadius.circular(6),
                                                 color: lightGrey.value
                                             ),
                                             child: Row(
                                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                               children: [
                                                 Text(
                                                     "Luxury Watches",
                                                     textAlign : TextAlign.center,
                                                     style :TextStyle(
                                                       fontSize : 16,
                                                       fontFamily: "Nunito Sans",
                                                       fontWeight  :FontWeight.w400,
                                                       color :   appController.luxuryWatches.value==false?grey2.value:darkGrey.value,

                                                     )),
                                                 appController.luxuryWatches.value==false?SizedBox(height: 0,width: 0,):   Icon(Icons.check,color: primaryColor.value,)
                                               ],
                                             ),
                                           ),
                                         ),
                                       ),
                                       Padding(
                                         padding: const EdgeInsets.symmetric(vertical: 6.0),
                                         child: InkWell(onTap: (){
                                           appController.samsung.value==false?
                                           appController.samsung.value=true:
                                           appController.samsung.value=false;



                                         },
                                           child: Container(
                                             height: 56,
                                             width: MediaQuery.of(context).size.width,
                                             padding: EdgeInsets.symmetric(horizontal: 14),
                                             decoration: BoxDecoration(
                                                 borderRadius: BorderRadius.circular(6),
                                                 color: lightGrey.value
                                             ),
                                             child: Row(
                                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                               children: [
                                                 Text(
                                                     "Samsung",
                                                     textAlign : TextAlign.center,
                                                     style :TextStyle(
                                                       fontSize : 16,
                                                       fontFamily: "Nunito Sans",
                                                       fontWeight  :FontWeight.w400,
                                                       color :   appController.samsung.value==false?grey2.value:darkGrey.value,

                                                     )),
                                                 appController.samsung.value==false?SizedBox(height: 0,width: 0,):   Icon(Icons.check,color: primaryColor.value,)
                                               ],
                                             ),
                                           ),
                                         ),
                                       ),
                                       Padding(
                                         padding: const EdgeInsets.symmetric(vertical: 6.0),
                                         child: InkWell(onTap: (){
                                           appController.laptops.value==false?
                                           appController.laptops.value=true:
                                           appController.laptops.value=false;



                                         },
                                           child: Container(
                                             height: 56,
                                             width: MediaQuery.of(context).size.width,
                                             padding: EdgeInsets.symmetric(horizontal: 14),
                                             decoration: BoxDecoration(
                                                 borderRadius: BorderRadius.circular(6),
                                                 color: lightGrey.value
                                             ),
                                             child: Row(
                                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                               children: [
                                                 Text(
                                                     "Laptops",
                                                     textAlign : TextAlign.center,
                                                     style :TextStyle(
                                                       fontSize : 16,
                                                       fontFamily: "Nunito Sans",
                                                       fontWeight  :FontWeight.w400,
                                                       color :   appController.laptops.value==false?grey2.value:darkGrey.value,

                                                     )),
                                                 appController.laptops.value==false?SizedBox(height: 0,width: 0,):   Icon(Icons.check,color: primaryColor.value,)
                                               ],
                                             ),
                                           ),
                                         ),
                                       ),
                                       Padding(
                                         padding: const EdgeInsets.symmetric(vertical: 6.0),
                                         child: InkWell(onTap: (){
                                           appController.menShoe.value==false?
                                           appController.menShoe.value=true:
                                           appController.menShoe.value=false;



                                         },
                                           child: Container(
                                             height: 56,
                                             width: MediaQuery.of(context).size.width,
                                             padding: EdgeInsets.symmetric(horizontal: 14),
                                             decoration: BoxDecoration(
                                                 borderRadius: BorderRadius.circular(6),
                                                 color: lightGrey.value
                                             ),
                                             child: Row(
                                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                               children: [
                                                 Text(
                                                     "Men Shoe",
                                                     textAlign : TextAlign.center,
                                                     style :TextStyle(
                                                       fontSize : 16,
                                                       fontFamily: "Nunito Sans",
                                                       fontWeight  :FontWeight.w400,
                                                       color :   appController.menShoe.value==false?grey2.value:darkGrey.value,

                                                     )),
                                                 appController.menShoe.value==false?SizedBox(height: 0,width: 0,):   Icon(Icons.check,color: primaryColor.value,)
                                               ],
                                             ),
                                           ),
                                         ),
                                       ),
                                       Padding(
                                         padding: const EdgeInsets.symmetric(vertical: 6.0),
                                         child: InkWell(onTap: (){
                                           appController.womenJewellery.value==false?
                                           appController.womenJewellery.value=true:
                                           appController.womenJewellery.value=false;



                                         },
                                           child: Container(
                                             height: 56,
                                             width: MediaQuery.of(context).size.width,
                                             padding: EdgeInsets.symmetric(horizontal: 14),
                                             decoration: BoxDecoration(
                                                 borderRadius: BorderRadius.circular(6),
                                                 color: lightGrey.value
                                             ),
                                             child: Row(
                                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                               children: [
                                                 Text(
                                                     "Women Jewellery",
                                                     textAlign : TextAlign.center,
                                                     style :TextStyle(
                                                       fontSize : 16,
                                                       fontFamily: "Nunito Sans",
                                                       fontWeight  :FontWeight.w400,
                                                       color :   appController.womenJewellery.value==false?grey2.value:darkGrey.value,

                                                     )),
                                                 appController.womenJewellery.value==false?SizedBox(height: 0,width: 0,):   Icon(Icons.check,color: primaryColor.value,)
                                               ],
                                             ),
                                           ),
                                         ),
                                       ),



                                     ],
                                   ),
                                 ),
                               ),
                             )
                            ],
                          ),
                        )),
                  ),
                ],
              ),
            ),
        ),
          );
      },
    );
  }


  static Widget showErrorMessage(String errorMessage) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, top: 2.0, bottom: 5),
      child: Container(
        width: 200,
        child: Text(
          errorMessage,
          style:  TextStyle(
            color:primaryColor.value,
            fontSize: 14,
            fontWeight: FontWeight.w400,
            fontFamily: "Nunito Sans",
          )
        ).animate()
            .fade(duration: 500.ms)
            .scale(delay: 00.ms),
      ),
    );
  }

  static Widget confirmationDialogUI(context, a1, a2,
      {String? title, String? description, Function? onConfirm}) {
    return Theme(
      data: Theme.of(context).copyWith(dialogBackgroundColor: cardColor.value),
      child: Transform.scale(
        scale: a1.value,
        child: Opacity(
          opacity: a1.value,
          child: AlertDialog(
            elevation: 10,
            backgroundColor: cardColor.value,
            shape: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(12.0)),
            actionsPadding:
                EdgeInsets.only(left: 18, right: 18, bottom: 18, top: 0),
            title: Center(
              child: Text(
                "$title",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: inputFieldTextColor.value,
                  fontFamily: 'sfpro',
                ),
              ),
            ),
            content: Text(
              "$description",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                height: 1.4,
                color: inputFieldTextColor.value,
                fontFamily: 'sfpro',
              ),
            ),
            actionsAlignment: MainAxisAlignment.center,
            actions: <Widget>[
              Container(
                height: 38,
                padding: EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  border: Border.all(width: 1, color: primaryColor.value),
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
                child: TextButton(
                  child: Text(
                    "$description".contains('delete') ? 'Cancel' : 'Skip',
                    style: TextStyle(
                      fontSize: 14,
                      color: inputFieldTextColor.value,
                      fontFamily: 'sfpro',
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ),
              SizedBox(width: 4),
              Container(
                height: 38,
                padding: EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: primaryColor.value,
                  border: Border.all(width: 1, color: primaryColor.value),
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
                child: TextButton(
                  child: Text(
                    "$description".contains('delete') ? 'Delete' : "Enable",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white,
                      fontFamily: 'sfpro',
                    ),
                  ),
                  onPressed: () async {},
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }



  categoryFilterBottomSheet(
    context,
  ) {
    showModalBottomSheet(
      backgroundColor: cardColor.value,
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(15),
          topLeft: Radius.circular(15),
        ),
      ),
      // isScrollControlled: true,
      builder: (context) => StatefulBuilder(
        builder: (BuildContext context, StateSetter setState) {
          return SafeArea(
            child: Obx(
              () => Column(
                children: [
                  SizedBox(
                    height: 20,
                  ),
                  Padding(
                    padding: EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Choose Wallet',
                          style: TextStyle(
                            color: headingColor.value,
                            fontStyle: FontStyle.normal,
                            fontWeight: FontWeight.w600,
                            fontSize: 26.0,
                            letterSpacing: 0.36,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Get.back();
                          },
                          child: Container(
                            color: Colors.transparent,
                            child: Icon(
                              Icons.clear,
                              color: headingColor.value,
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 25,
                  ),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.only(
                          top: 16,
                          left: 16,
                          right: 16,
                          bottom: MediaQuery.of(context).viewInsets.bottom),
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            chainSelectionRow(
                                network: 'BTC Wallet',
                                address: '0x000...000',
                                imgName: 'btc'),
                            SizedBox(
                              height: 10,
                            ),
                            chainSelectionRow(
                                network: 'Ethereum Wallet',
                                address: '0x000...000',
                                imgName: 'eth'),
                            SizedBox(
                              height: 10,
                            ),
                            chainSelectionRow(
                                network: 'BSC Wallet',
                                address: '0x000...000',
                                imgName: 'bsc'),
                            SizedBox(
                              height: 10,
                            ),
                            chainSelectionRow(
                                network: 'Tron Wallet',
                                address: '0x000...000',
                                imgName: 'tron'),
                            SizedBox(
                              height: 10,
                            ),
                            chainSelectionRow(
                                network: 'Avalanche Wallet',
                                address: '0x000...000',
                                imgName: 'avx'),
                            SizedBox(
                              height: 10,
                            ),
                            chainSelectionRow(
                                network: 'Fantom Wallet',
                                address: '0x000...000',
                                imgName: 'ftm'),
                            SizedBox(
                              height: 10,
                            ),
                            chainSelectionRow(
                                network: 'Optimism Wallet',
                                address: '0x000...000',
                                imgName: 'op'),
                            SizedBox(
                              height: 25,
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget chainSelectionRow(
      {String? network,
      String? address,
      String? imgName,
      Function? onChainSelection}) {
    return GestureDetector(
      onTap: () {
        onChainSelection?.call(network);
        Get.back();
      },
      child: Container(
        width: Get.width,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: inputFieldBackgroundColor.value),
        padding: EdgeInsets.all(12),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Image.asset(
                    'assets/imgs/chains/$imgName.png',
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$network',
                        style: TextStyle(
                          fontFamily: 'sfpro',
                          color: headingColor.value,
                          fontStyle: FontStyle.normal,
                          fontWeight: FontWeight.w600,
                          fontSize: 16.0,
                          letterSpacing: 0.37,
                        ),
                      ),
                      Text(
                        '$address',
                        style: TextStyle(
                          fontFamily: 'sfpro',
                          color: placeholderColor,
                          fontStyle: FontStyle.normal,
                          fontWeight: FontWeight.w400,
                          fontSize: 14.0,
                          letterSpacing: 0.44,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: placeholderColor,
              ),
            ],
          ),
        ),
      ),
    );
  }


}

class BottomSheet extends StatefulWidget {
  const BottomSheet({super.key});

  @override
  State<BottomSheet> createState() => _BottomSheetState();
}

class _BottomSheetState extends State<BottomSheet> {
  @override
  Widget build(BuildContext context) {
    return Obx(() => CommonWidgets().bottomSheetSelectFiles(context));
  }
}
