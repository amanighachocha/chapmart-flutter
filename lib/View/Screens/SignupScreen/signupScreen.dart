import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:nextshop/Constants/colors.dart';
import 'package:nextshop/View/Screens/Verification/verification.dart';
import 'package:nextshop/View/Widgets/inputFields.dart';

import '../../../Services/utilServices.dart';
import '../../Widgets/commonWidgets.dart';
import '../../Widgets/customButton/custombutton.dart';
class SignupScreen extends StatefulWidget {

  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen>with SingleTickerProviderStateMixin {

  var checkBoxValue=false;

  void initState() {
    // TODO: implement initState
    super.initState();

  }


  void dispose() {
    // TODO: implement d
    super.dispose();

  }

  @override
  Widget build(BuildContext context) {
    return
      Obx(() => Scaffold(
        // backgroundColor: primaryBackgroundColor.value,
        body: Container(

          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
              color: Color(0xffFFFFFF)
          ),
          child: SingleChildScrollView(
            child: Column
              (
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                    height: 320,
                    width: MediaQuery.of(context).size.width,
                    padding: EdgeInsets.zero,

                    child: SvgPicture.asset("assets/images/Group 14-min.svg",fit: BoxFit.fill,height: 320,width:MediaQuery.of(context).size.width ,)),
                SizedBox(height: 20,),
                Column(
                  children: [
                    Text(
                        "Create an account",
                        textAlign : TextAlign.center,
                        style :TextStyle(
                          fontSize : 25,
                          fontFamily: "Nunito Sans",

                          fontWeight  :FontWeight.w600,
                          color :Color(0xFF2D2E4A),

                        )
                    ),
                    SizedBox(height: 26,),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18.0),
                      child: InputFields(headerText: "",prefixIcon:Padding(
                        padding:  EdgeInsets.symmetric(vertical: 15.0),
                        child: SvgPicture.asset("assets/images/Group 5.svg"),
                      ), hintText: "Name",onChange: (val) {}),
                    ),
                    SizedBox(height: 30,),


                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18.0),
                      child: InputFields(headerText: "",prefixIcon:Padding(
                        padding:  EdgeInsets.symmetric(vertical: 15.0),
                        child: SvgPicture.asset("assets/images/Group 4.svg"),
                      ), hintText: "Email",onChange: (val){

                      }),
                    ),
                    SizedBox(height: 30,),

                    InputFieldPassword(hintText: "Password",prefixIcon:SvgPicture.asset("assets/images/Group 3.svg"),headerText: "" ,onChange: (val){

                    },),
                    SizedBox(height: 24,),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18.0),
                      child: Row(
                        children: [
                          Container(
                            height:30,
                            width: 30,
                            child: Checkbox(

                                activeColor: primaryColor.value,
                                value: checkBoxValue, onChanged: ( value){

                              checkBoxValue=value!;
                              setState(() {

                              });
                            }),
                          ),
                          Text(
                              "I agree with the",
                              textAlign : TextAlign.center,
                              style :TextStyle(
                                fontSize : 14,
                                fontFamily: "Nunito Sans",
                                fontWeight  :FontWeight.w400,
                                color :Color(0xFFA7A6B4),

                              )
                          ),
                          Text(
                              " terms & conditions.",
                              textAlign : TextAlign.center,
                              style :TextStyle(
                                fontSize : 14,
                                fontFamily: "Nunito Sans",
                                fontWeight  :FontWeight.w400,
                                color :Color(0xFFEF643F),

                              )
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 14,),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18.0),
                      child: CustomButton(title: "Sign Up",onTap: (){


                        Navigator.push(context, MaterialPageRoute(builder: (context)=>Verification()));

                        // Navigator.push(context, MaterialPageRoute(builder: (context)=>Verification()));
                      }),
                    ),
                    SizedBox(height: 14,),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                            "Already have account?",
                            textAlign : TextAlign.center,
                            style :TextStyle(
                              fontSize : 14,
                              fontFamily: "Nunito Sans",
                              fontWeight  :FontWeight.w400,
                              color :Color(0xFFA7A6B4),

                            )
                        ),
                        InkWell(
                          onTap: (){
                            Navigator.pop(context);
                            // Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
                          },
                          child: Text(
                              " Sign in",
                              textAlign : TextAlign.center,
                              style :TextStyle(
                                fontSize : 14,
                                fontFamily: "Nunito Sans",
                                fontWeight  :FontWeight.w400,
                                color :Color(0xFFEF643F),

                              )
                          ),
                        ),
                      ],
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      ));

  }

}
