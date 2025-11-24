import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:nextshop/View/Screens/UpdatePassword/updatePassword.dart';
import 'package:nextshop/View/Screens/Verified/verified.dart';
import 'package:pinput/pinput.dart';

import '../../../Constants/colors.dart';
import '../../../Controller/appControllers.dart';
import '../../Widgets/customButton/custombutton.dart';
class Verification extends StatefulWidget {
  final String? name;
  final bool? forgotPassword;
   Verification({super.key,this.forgotPassword,this.name});

  @override
  State<Verification> createState() => _VerificationState();
}

class _VerificationState extends State<Verification> {
   var _seconds = 59;
  var otp="222222";
  late ValueNotifier<int> _timerValue;
  void startTimer() {
    Future.delayed(Duration(seconds: 1), () {
      if (_timerValue.value > 0) {
        _timerValue.value--;
        startTimer();
      } else {
        // _seconds = 5;
        // print("cccghj");
        // startTimer();

        setState(() {

        });
        // Timer is done, you can enable the "Send Code Again" functionality here.
      }
    });
  }
  final appController = Get.find<AppController>();
  final defaultPinTheme = PinTheme(
    width: 45,

    height: 45,
    textStyle: TextStyle(
        fontSize: 16,
        color: Color(0xffA7A6B4),
        fontWeight: FontWeight.w600),
    decoration: BoxDecoration(
      border: Border.all(color: Color(0xffA7A6B4)),
      borderRadius: BorderRadius.circular(16),
    ),
  );

  final TextEditingController otpC = TextEditingController();


  void resetTimer() {
    print("cccghj");

    _seconds = 5;
    print("cccghj");
    startTimer();

    setState(() {

    });
  }
  @override
  void initState() {
    super.initState();
    _timerValue = ValueNotifier<int>(_seconds);
    startTimer();

  }
  @override
  void dispose() {
    _timerValue.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(width:1,color:primaryColor.value),
      borderRadius: BorderRadius.circular(16),

    );
    final submittedPinTheme = defaultPinTheme.copyWith(
      textStyle: TextStyle(color: textHeadingColor.value,fontSize: 16,fontWeight: FontWeight.w600),
      decoration: defaultPinTheme.decoration?.copyWith(

        border: Border.all(width: 1,color: primaryColor.value),
        borderRadius: BorderRadius.circular(16)


      ),
    );
    final errPinTheme = defaultPinTheme.copyWith(
      textStyle: TextStyle(color: textHeadingColor.value,fontSize: 16,fontWeight: FontWeight.w600),
      decoration: defaultPinTheme.decoration?.copyWith(

          border: Border.all(width: 1,color: primaryColor.value),
          borderRadius: BorderRadius.circular(16)


      ),
    );

    return Scaffold(
      body: Container(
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

                      child: SvgPicture.asset("assets/images/Group 14-min.svg",fit: BoxFit.fill,height: 320,width:MediaQuery.of(context).size.width ,)),                  Positioned(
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
              SizedBox(height: 30,),
              Text(
                  "Verification",
                  textAlign : TextAlign.center,
                  style :TextStyle(
                    fontSize : 25,
                    fontFamily: "Nunito Sans",

                    fontWeight  :FontWeight.w600,
                    color :headingColor.value,

                  )
              ),
              SizedBox(height: 24,),
              Container(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Center(
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                          text: 'A 6 digits verification code has been sent on your email',
                          style: TextStyle(
                              fontSize : 16,
                              fontFamily: "Nunito Sans",

                              fontWeight  :FontWeight.w400,
                              color :headingColor.value,),
                          children: <TextSpan>[
                            TextSpan(text: ' user@email.com',
                                style: TextStyle(
                                  fontSize : 16,
                                  fontFamily: "Nunito Sans",

                                  fontWeight  :FontWeight.w600,
                                  color :headingColor.value),

                            )
                          ]
                      ),
                    ),
                  )
              ),
              SizedBox(height: 24,),
              ValueListenableBuilder<int>(
                valueListenable: _timerValue,
                builder: (context, value, child) {
                  _seconds=_timerValue.value;

                  print("$_timerValue");
                  return Text(
                      "01:$_seconds",
                      textAlign : TextAlign.center,
                      style :TextStyle(
                        fontSize : 31,
                        fontFamily: "Nunito Sans",

                        fontWeight  :FontWeight.w700,
                        color :primaryColor.value,

                      )
                  );
                },
              ),

              SizedBox(height: 24,),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Pinput(




                      length: 6,
                      errorTextStyle: TextStyle(    fontSize : 14,
                        fontFamily: "Nunito Sans",

                        fontWeight  :FontWeight.w400,
                        color :primaryColor.value,
                      ),

                      defaultPinTheme: defaultPinTheme,
                      focusedPinTheme: focusedPinTheme,
                      submittedPinTheme: submittedPinTheme,
                      errorPinTheme: errPinTheme,
                      validator: (s) {



                        return"";
                          // otpC.text == otp
                          //   ? null
                          //   : 'Wrong verification code has been entered.';
                      },
                      autofocus: true,
                      closeKeyboardWhenCompleted: true,
                      pinputAutovalidateMode:
                      PinputAutovalidateMode.onSubmit,
                      showCursor: true,
                      onCompleted: (pin) {
                        otpC.text = pin;
                      })
                ],
              ),
              SizedBox(height: 24,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: CustomButton(title: "Verify",onTap: (){
                 //
                 // if( otpC.text == otp){
                 //   print("saqib");
                 //
                 // }else
                  widget.forgotPassword==true?
                  Get.to(()=>UpdatePassword(),transition: Transition.rightToLeftWithFade):
                  Get.to(()=>Verified(),transition: Transition.rightToLeftWithFade);


                 // Navigator.push(context, MaterialPageRoute(builder: (context)=>UpdatePassword())):

                  // Navigator.push(context, MaterialPageRoute(builder: (context)=>Verified()));
                }),
              ),
              SizedBox(height: 14,),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                      "Didn’t received the code?",
                      textAlign : TextAlign.center,
                      style :TextStyle(
                        fontSize : 14,
                        fontFamily: "Nunito Sans",
                        fontWeight  :FontWeight.w400,
                        color :textHeadingColor.value,

                      )
                  ),
                  InkWell(
                    onTap: (){
                      // _seconds == 0 ? startTimer() : null;

                    },
                    child: Text(
                        " Send Again",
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
              ),



            ],
          ),
        ),
      ),
    );
  }
}
