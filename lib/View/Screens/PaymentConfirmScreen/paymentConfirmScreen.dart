import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nextshop/View/Screens/TraceOrder/traceOrder.dart';
import 'package:nextshop/View/Widgets/customButton/custombutton.dart';

import '../../../Constants/colors.dart';
import '../../Widgets/bottomNavBar.dart';
import '../SignupScreen/signupScreen.dart';
class PaymentConfirmScreen extends StatelessWidget {
  const PaymentConfirmScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0,vertical: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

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
                  Text("Check Out",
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
             Column(
               children: [
                 Container(height: 140,

                 width: 140,
                   decoration: BoxDecoration(
                     shape: BoxShape.circle,
                     color: lightGrey.value
                   ),
                   child: Center(child: Image.asset("assets/images/paymentConfirm.png",height: 64,width: 64,)),
                 ),
                 SizedBox(height: 24,),

                 Text("We are on it!",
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
               ],
             ),
              Column(
                children: [
                  CustomButton(
                    onTap: (){
                      Get.to(()=>Traceorder(),transition: Transition.rightToLeftWithFade);

                    },
                    title: "Trace my order",
                  ),
                  SizedBox(height: 16,),
                  InkWell(
                    onTap: (){ Get.offAll(BottomNavBar());},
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
                  )

                ],
              )

            ],
          ),
        ),
      ),
    );
  }
}
