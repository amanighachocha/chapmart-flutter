import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nextshop/Constants/colors.dart';
import 'package:nextshop/View/Screens/LoginScreen/loginScreen.dart';
import 'package:page_transition/page_transition.dart';

import '../../Widgets/customButton/custombutton.dart';

/*

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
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
              child:Image.asset("assets/images/Background Image.png", fit: BoxFit.fill,),
            ),
          ),

          Positioned(child:  Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            padding: EdgeInsets.symmetric(horizontal: 20,vertical: 20),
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
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Stack(

                      children: [
                        SvgPicture.asset("assets/images/Subtract (2).svg",width: MediaQuery.of(context).size.width,),
                        Positioned(child:   Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10,),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SizedBox(height: 40,),

                              Text(
                                  "Shop Smart, Shop Stylish: Your Ultimate E-Commerce Companion!",
                                  textAlign : TextAlign.center,
                                  style :TextStyle(
                                    fontSize : 25,
                                    fontFamily: "Nunito Sans",

                                    fontWeight  :FontWeight.w700,
                                    color :Color(0xFFFFFFFF),

                                  )
                              ),
                            ],
                          ),
                        ),)
                      ],
                    ),
                    Positioned.fill(
                        bottom: -31,


                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: GestureDetector(
                            onTap: (){
                              Navigator.push(context, PageTransition(type: PageTransitionType.fade, child: LoginScreen()));

                            },
                            child: Container(
                              height: 87,
                              width: 87,
                              decoration: BoxDecoration(
                                  color: primaryColor.value,
                                  shape: BoxShape.circle
                              ),
                              child: Icon(CupertinoIcons.arrow_right,color: Colors.white,size: 28,),
                            ),
                          ),
                        ))
                  ],
                ),
                SizedBox(height: 55)

                // GestureDetector(
                //     onTap: (){
                //       // Navigator.pop(context);
                //       Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
                //     },
                //     child: Image.asset("assets/images/Group 1.png"))

              ],
            ),
          ),)
        ],
      ),
    );
  }
}


 */

class OnboardingScreen extends StatelessWidget {
  final PageController controller;
  final List<OnboardingContent> contentList;
  final int currentPage;
  final VoidCallback onLastPage;
  final Function(int) onPageChanged;

  const OnboardingScreen({
    super.key,
    required this.controller,
    required this.contentList,
    required this.currentPage,
    required this.onLastPage,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: controller,
              onPageChanged: onPageChanged,
              itemCount: contentList.length,
              itemBuilder: (context, index) {
                final content = contentList[index];
                return Padding(
                  padding: const EdgeInsets.all(0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 500),
                        height: 320,
                        width: MediaQuery.of(context).size.width,
                        padding: EdgeInsets.zero,
                        child: Image.asset(content.imagePath),
                      ),
                      const SizedBox(height: 40),
                      Text(
                        content.title,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        content.description,
                        style: const TextStyle(fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(contentList.length, (index) {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 6),
                width: currentPage == index ? 20 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: currentPage == index ? Colors.blue : Colors.grey,
                  borderRadius: BorderRadius.circular(10),
                ),
              );
            }),
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: ElevatedButton(
              onPressed: () {
                if (currentPage < contentList.length - 1) {
                  controller.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                } else {
                  onLastPage();
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xffE68523), 
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                elevation: 4,
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Nunito Sans',
                ),
              ),
              child: Text(
                currentPage == contentList.length - 1 ? 'Get Started' : 'Next',
              ),
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

class OnboardingContent {
  final String imagePath;
  final String title;
  final String description;

  OnboardingContent({
    required this.imagePath,
    required this.title,
    required this.description,
  });
}
