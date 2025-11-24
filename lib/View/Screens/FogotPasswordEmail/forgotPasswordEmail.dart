import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:nextshop/View/Screens/UpdatePassword/updatePassword.dart';
import 'package:nextshop/View/Screens/Verification/verification.dart';

import '../../../Controller/appControllers.dart';
import '../../../Services/utilServices.dart';
import '../../Widgets/commonWidgets.dart';
import '../../Widgets/customButton/custombutton.dart';
import '../../Widgets/inputFields.dart';
class ForgotPasswordEmail extends StatefulWidget {
  const ForgotPasswordEmail({super.key});

  @override
  State<ForgotPasswordEmail> createState() => _ForgotPasswordEmailState();
}

class _ForgotPasswordEmailState extends State<ForgotPasswordEmail> with SingleTickerProviderStateMixin {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();

  }

  @override
  Widget build(BuildContext context) {
    return
      Scaffold(

        body: ScrollConfiguration(
          behavior: ScrollBehavior(),
          child: Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            color: Color(0xffFFFFFF),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Stack(
                    children: [
                      Container(
                          height: 320,
                          width: MediaQuery.of(context).size.width,
                          padding: EdgeInsets.zero,

                          child: SvgPicture.asset("assets/images/Group 14-min.svg",fit: BoxFit.fill,height: 320,width:MediaQuery.of(context).size.width ,)),
                      Positioned(
                          top: 50,
                          left: 20,
                          child: InkWell(
                            onTap: (){
                              Navigator.pop(context);
                            },
                            child: Container(height: 40,width: 40,decoration: BoxDecoration(
                        color: Color(0xffFFFFFF).withOpacity(0.30),
                        shape: BoxShape.circle

                      ),
                              child: Icon(
                               Icons.arrow_back,
                                color: Color(0xffFFFFFF),
                              ),

                            ),
                          )),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18.0),
                    child: Text(
                        "Enter the associated email ID",
                        textAlign : TextAlign.center,
                        style :TextStyle(
                          fontSize : 25,
                          fontFamily: "Nunito Sans",

                          fontWeight  :FontWeight.w600,
                          color :Color(0xFF2D2E4A),

                        )
                    ),
                  ),
                  SizedBox(height: 24,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 22.0),
                    child: Text(
                      'Enter the associated email with the account to get verification code on. ',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize : 16,
                        fontFamily: "Nunito Sans",

                        fontWeight  :FontWeight.w400,
                        color :Color(0xFF2D2E4A),),),
                  ),
                  SizedBox(height: 85,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18.0),

                    child: InputFields(headerText: "",prefixIcon:Padding(
                      padding:  EdgeInsets.symmetric(vertical: 15.0),
                 child: SvgPicture.asset("assets/images/Group 4.svg"),
                    ), hintText: "Email",  onChange: (val){


                    }),
                  ),



                  SizedBox(height: 67,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18.0),
                    child: CustomButton(title: "Get verification code",onTap: (){
                      Get.to(()=>Verification(
                        forgotPassword: true,
                      ),transition: Transition.rightToLeftWithFade);

                      // Navigator.push(context, MaterialPageRoute(builder: (context)=>Verification()));
                    }),
                  ),
                  SizedBox(height: 17,),



                ],
              ),
            ),
          ),
        ),
      );

  }

}
