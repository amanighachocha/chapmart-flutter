import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:nextshop/Controller/appControllers.dart';
import 'package:nextshop/Utils/debugger_print.dart';
import 'package:nextshop/View/Screens/FogotPasswordEmail/forgotPasswordEmail.dart';
import 'package:nextshop/View/Screens/SignupScreen/signupScreen.dart';
import 'package:nextshop/View/Widgets/bottomNavBar.dart';
import 'package:nextshop/View/Widgets/inputFields.dart';
import 'package:nextshop/View/Widgets/loading_dialog.dart';
import '../../../Constants/colors.dart';
import '../../../Services/authService.dart';
import '../../../Services/utilServices.dart';
import '../../../Utils/utils.dart';
import '../../Widgets/commonWidgets.dart';
import '../../Widgets/customButton/custombutton.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  Offset offset = Offset.zero;

  AppController appController = Get.find<AppController>();
  late Animation<double> _animation;
  late AnimationController _controller;
  bool _isVisible = false;

  var checkBoxValue = false;
  TextEditingController _emailC = TextEditingController();
  TextEditingController _pwdC = TextEditingController();

  final _formkey = GlobalKey<FormState>();

  final AuthService authService = AuthService();

  Future<void> loginUser() async {
    if (_formkey.currentState != null && _formkey.currentState!.validate()) {
      String email = _emailC.text.trim();
      String password = _pwdC.text.trim();

      if (email.isEmpty || password.isEmpty) {
        Util.showToast("Please fill in all fields.");
        return;
      }

      try {
        // Show loading indicator
        // Util.showLoadingDialog("Logging in...");

        // Attempt login
        LoadingDialog.show(message: "Logging in user. Please wait.");
        bool success = await authService.loginUser(email, password);
        LoadingDialog.hide();

        // Dismiss loading dialog
        //Get.back();

        if (success) {
          //FocusManager.instance.primaryFocus?.unfocus();
          //Get.offAll(() => BottomNavBar(), transition: Transition.rightToLeftWithFade);
          Util.showToast("Login successful!");
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => BottomNavBar()),
          );
        } else {
          Util.showToast("Invalid credentials. Please try again.");
        }
      } catch (e) {
        debuggerPrint("Login error: $e");
        Get.back(); // Close loading dialog if an error occurs
        Util.showToast("An error occurred: ${e.toString()}");
      }
    } else {
      Util.showToast("Please enter valid email and password.");
    }
  }

  void _animateText() {
    if (!_controller.isAnimating) {
      // _controller.reset();
      _controller.forward();
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 200),
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(_controller);
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          _isVisible = !_isVisible;
        });
      }
    });
  }

  @override
  void dispose() {
    appController.showOnBoarding2.value = false;
    _emailC.dispose();
    _pwdC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
          // backgroundColor: primaryBackgroundColor.value,
          body: Stack(
            children: [
              Container(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(color: Color(0xffFFFFFF)),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                          height: 320,
                          width: MediaQuery.of(context).size.width,
                          padding: EdgeInsets.zero,
                          child: SvgPicture.asset(
                            "assets/images/Group 14-min.svg",
                            fit: BoxFit.fill,
                            height: 320,
                            width: MediaQuery.of(context).size.width,
                          )),
                      Form(
                          key: _formkey,
                          child: Column(
                            children: [
                              appController.isVisible == true
                                  ? SizedBox(
                                      height: 30,
                                    )
                                  : SizedBox(
                                      height: 30,
                                    ),
                              Text("Login",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 25,
                                    fontFamily: "Nunito Sans",
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF2D2E4A),
                                  )),
                              SizedBox(
                                height: 16,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 18.0),
                                child: InputFields(
                                    textController: _emailC,
                                    headerText: "",
                                    prefixIcon: Padding(
                                      padding:
                                          EdgeInsets.symmetric(vertical: 15.0),
                                      child: SvgPicture.asset(
                                          "assets/images/Group 4.svg"),
                                    ),
                                    hintText: "Email",
                                    onChange: (val) {}),
                              ),
                              SizedBox(
                                height: 30,
                              ),
                              InputFieldPassword(
                                textController: _pwdC,
                                hintText: "Password",
                                prefixIcon: SvgPicture.asset(
                                    "assets/images/Group 3.svg"),
                                headerText: "",
                                onChange: (val) {},
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 18.0, vertical: 5),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        Get.to(() => ForgotPasswordEmail(),
                                            transition:
                                                Transition.rightToLeftWithFade);

                                        // Navigator.push(context, MaterialPageRoute(builder: (context)=>ForgotPasswordEmail()));
                                      },
                                      child: Text("Forgot Password?",
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontFamily: "Nunito Sans",
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xFFEF643F),
                                          )),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 24,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 18.0),
                                child: CustomButton(
                                    title: "Sign in",
                                    onTap: () {
                                      loginUser();
                                    }),
                              ),
                              SizedBox(
                                height: 14,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("Not registered yet?",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontFamily: "Nunito Sans",
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xFFA7A6B4),
                                      )),
                                  InkWell(
                                    onTap: () {
                                      Get.to(() => SignupScreen(),
                                          transition:
                                              Transition.rightToLeftWithFade);
                                      // Navigator.push(context, PageTransition(type: PageTransitionType.rightToLeftWithFade,duration: Duration( milliseconds: 500), child: SignupScreen()));

                                      // Navigator.push(context, MaterialPageRoute(builder: (context)=>SignupScreen()));
                                    },
                                    child: Text(" Sign up",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontFamily: "Nunito Sans",
                                          fontWeight: FontWeight.w400,
                                          color: Color(0xFFEF643F),
                                        )),
                                  ),
                                ],
                              )
                            ],
                          )),
                    ],
                  ),
                ),
              ),
              /* Positioned(child:


           appController.showOnBoarding2.value==true? AnimatedSlide(
              offset: offset,
              duration: const Duration(milliseconds: 1000),
              curve: Curves.easeInOut,
              child: Container(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                    color: Colors.white
                ),
                child: Stack(
                  children: [
                    Container(
                      height: MediaQuery.of(context).size.height,
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                          color: Colors.black
                      ),
                      child: Container(
                        height: MediaQuery.of(context).size.height,
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(



                        ),
                        child:Image.asset("assets/images/Background Image-min.png", fit: BoxFit.fill,),
                      ),
                    ),

                    Positioned(child:  Container(
                      height: MediaQuery.of(context).size.height,
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                        // backgroundBlendMode: BlendMode.darken,
                        // gradient: LinearGradient(
                        //
                        //     colors: [Color(0xff000000).withOpacity(0.70),Color(0xff2D2E4A).withOpacity(0.6)],
                        //     begin: Alignment.topCenter,
                        //     end: Alignment.bottomCenter
                        // ),
                        // color: Colors.transparent.withOpacity(0.1)

                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text("Swipe Up",
                              style: TextStyle(
                                fontSize: 20,
                                fontFamily: "Nunito Sans",
                                fontWeight: FontWeight.w600,
                                color: background.value,
                              )),
                          SizedBox(height: 24,),
                          GestureDetector(
                            onVerticalDragEnd: (de) {



                              setState(() {
                                offset = Offset(offset.dx, -5);
                              });
                              Timer(
                                  Duration(seconds: 1),
                                      () { appController.showOnBoarding2.value=false;}
                                   );

                          },
                            child: Container(
                                height: 95,
                                width: 290,
                                child: Image.asset("assets/images/swipeUp-min.png",fit: BoxFit.fill,width: MediaQuery.of(context).size.width)),
                          )




                        ],
                      ),
                    ),)
                  ],
                ),
              ),
            ):SizedBox(height: 0,width: 0,),


            ) */
            ],
          ),
        ));
  }
}
