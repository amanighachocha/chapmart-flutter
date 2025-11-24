import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Constants/colors.dart';
class HelpCenter extends StatelessWidget {
  const HelpCenter({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 0.0),
          child: Column(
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
                    Text("Help Center",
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
                        },
                        child: Container(
                            height: 40,
                            width: 40,
                            padding: EdgeInsets.all(12),
                            decoration: BoxDecoration(
                                color: lightGrey.value, shape: BoxShape.circle),
                            child:Image.asset("assets/images/share.png")
                        )
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 24,
              ),










             Expanded(
               child: ScrollConfiguration(
                 behavior: NoGlowScrollBehavior(), // Use the custom ScrollBehavior here

                 child: SingleChildScrollView(
                   child: Container(
                     child: Column(
                       children: [

                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 18.0),
                           child: Row(
                             children: [
                               Text(
                                   "Popular Solutions",
                                   textAlign : TextAlign.center,
                                   style :TextStyle(
                                     fontSize : 20,
                                     fontFamily: "Nunito Sans",
                                     fontWeight  :FontWeight.w600,
                                     color :darkGrey.value,

                                   )),
                             ],
                           ),
                         ),
                         SizedBox(
                           height: 24,
                         ),
                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 18.0),
                           child: Row(
                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                             children: [
                               helpCenterContainer(
                                   image: "assets/images/help1.png",
                                   title: "Trace Order",
                                   color: Color(0xff95CCDD)
                               ),
                               helpCenterContainer(
                                   image: "assets/images/help2.png",
                                   title: "Refund Process",
                                   color: Color(0xffF6CF95)
                               ),
                               helpCenterContainer(
                                   image: "assets/images/help3.png",
                                   title: "Find Order",
                                   color: Color(0xffC5A6D9)
                               ),
                             ],
                           ),
                         ),
                         SizedBox(
                           height: 20,
                         ),
                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 18.0),
                           child: Row(
                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                             children: [
                               helpCenterContainer(
                                   image: "assets/images/help4.png",
                                   title: "Manage Orders",
                                   color: Color(0xffEBA592)
                               ),
                               helpCenterContainer(
                                   image: "assets/images/help5.png",
                                   title: "Suspicious Activity",
                                   color: Color(0xffC4CB97)
                               ),
                               helpCenterContainer(
                                   image: "assets/images/help6.png",
                                   title: "Payment Appeal",
                                   color: Color(0xff8FABD7)
                               ),
                             ],
                           ),
                         ),
                         SizedBox(
                           height: 24,
                         ),
                         Divider(
                           height: 2,
                           thickness: 2,
                           color: lightGrey.value,
                         ),
                         SizedBox(
                           height: 24,
                         ),
                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 18.0),
                           child: Row(
                             children: [
                               Text(
                                   "FAQs",
                                   textAlign : TextAlign.center,
                                   style :TextStyle(
                                     fontSize : 20,
                                     fontFamily: "Nunito Sans",
                                     fontWeight  :FontWeight.w600,
                                     color :darkGrey.value,

                                   )),
                             ],
                           ),

                         ),
                         qustionsWidget(
                             title: "I haven’t received my order. What should I do?"
                         ),
                         qustionsWidget(
                             title: "How to check /receive my refund?"
                         ),
                         qustionsWidget(
                             title: "How to open dispute?"
                         ),
                         qustionsWidget(
                             title: "How to cancel my order?"
                         ),
                         qustionsWidget(
                             title: "When will the seller send out the order?"
                         ),
                         qustionsWidget(
                             title: "When will the seller send out the order?"
                         ),
                         SizedBox(height: 24,)
                       ],
                     ),
                   ),
                 ),
               ),
             )


            ],
          ),
        ),
      ),
    );
  }
  Widget qustionsWidget({String? title}){
    return InkWell(
      onTap: (){
        Get.to(()=>HelpCenterDetail(),transition: Transition.rightToLeftWithFade);

      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0,vertical: 10),
        child: Row(
          children: [
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                        "$title",
                        style :TextStyle(
                          fontSize : 16,
                          fontFamily: "Nunito Sans",
                          fontWeight  :FontWeight.w400,
                          color :grey3.value,

                        )),
                  ),
                ],
              ),
            ),
            SizedBox(width: 15,),
            Icon(Icons.navigate_next,size: 25,color: darkGrey.value,)

          ],
        ),
      ),
    );
  }
  Widget helpCenterContainer(
  {
    String? image,
    String? title,
    Color? color
}
      ){
    return    InkWell(

      onTap: (){
        Get.to(()=>HelpCenterDetail(),transition: Transition.rightToLeftWithFade);

      },
      child: Container(
        width: 95,
        height: 120,

        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
            color: lightGrey.value,
            borderRadius: BorderRadius.circular(12)
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
              height: 56,
              width: 56,

              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: color

              ),
              child: Image.asset("${image}"),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: Text(
                  "$title",
                  textAlign : TextAlign.center,
                  style :TextStyle(
                    fontSize : 14,
                    fontFamily: "Nunito Sans",
                    fontWeight  :FontWeight.w400,
                    color :grey3.value,

                  )),
            ),
          ],
        ),
      ),
    );
  }
}
class HelpCenterDetail extends StatelessWidget {
  HelpCenterDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 0.0),
          child: Column(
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
                    Text("Help Center",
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
                        },
                        child: Container(
                            height: 40,
                            width: 40,
                            padding: EdgeInsets.all(12),
                            decoration: BoxDecoration(
                                color: lightGrey.value, shape: BoxShape.circle),
                            child:Image.asset("assets/images/share.png")
                        )
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 24,
              ),
              Expanded(
                child: ScrollConfiguration(
                  behavior: NoGlowScrollBehavior(),
                  child: SingleChildScrollView(
                    child: Container(
                      child: Column(
                        children: [

                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 18.0),
                            child: Row(
                              children: [
                                Text(
                                    "Unpaid Order",
                                    textAlign : TextAlign.center,
                                    style :TextStyle(
                                      fontSize : 20,
                                      fontFamily: "Nunito Sans",
                                      fontWeight  :FontWeight.w600,
                                      color :darkGrey.value,

                                    )),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 24,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 18.0),
                            child: Text(
                                "Lorem ipsum dolor sit amet consectetur. Non eu sit odio pulvinar. Dolor dui ornare morbi in et laoreet augue. Vel ut lobortis tincidunt eget turpis interdum euismod nullam vitae. Orci pretium in tortor fusce egestas in. Lacus iaculis sit at molestie.",
                                textAlign : TextAlign.justify,

                                style :TextStyle(
                                  fontSize : 16,
                                  fontFamily: "Nunito Sans",
                                  fontWeight  :FontWeight.w400,
                                  color :darkGrey.value,

                                )),
                          ),
                          SizedBox(
                            height: 32,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 18.0),
                            child: Row(
                              children: [
                                Text(
                                    "Paid Order",
                                    textAlign : TextAlign.center,
                                    style :TextStyle(
                                      fontSize : 20,
                                      fontFamily: "Nunito Sans",
                                      fontWeight  :FontWeight.w600,
                                      color :darkGrey.value,

                                    )),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 24,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 18.0),
                            child: Text(
                                """Lorem ipsum dolor sit amet consectetur. Sed fermentum sapien fames nunc proin. Non enim rutrum libero malesuada velit turpis platea congue. Et volutpat felis congue dolor. Porttitor nec donec. Nunc auctor ullamcorper pulvinar nibh.

Bibendum tortor et cursus enim etiam egestas lobortis eu. Lobortis ut consequat aliquam dignissim facilisis. A blandit urna convallis scelerisque integer nisi pellentesque morbi libero.""",
                                textAlign : TextAlign.justify,

                                style :TextStyle(
                                  fontSize : 16,
                                  fontFamily: "Nunito Sans",
                                  fontWeight  :FontWeight.w400,
                                  color :darkGrey.value,

                                )),
                          ),
                          SizedBox(
                            height: 32,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 18.0),
                            child: Row(
                              children: [
                                Text(
                                    "Note",
                                    textAlign : TextAlign.center,
                                    style :TextStyle(
                                      fontSize : 20,
                                      fontFamily: "Nunito Sans",
                                      fontWeight  :FontWeight.w600,
                                      color :darkGrey.value,

                                    )),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 24,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 18.0),
                            child: Text(
                               "Lorem ipsum dolor sit amet consectetur. Sed fermentum sapien fames nunc proin.",

                                    textAlign : TextAlign.justify,

                                style :TextStyle(
                                  fontSize : 16,
                                  fontFamily: "Nunito Sans",
                                  fontWeight  :FontWeight.w400,
                                  color :darkGrey.value,

                                )),
                          ),
                          SizedBox(
                            height: 40,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                  "Is it useful for you?",
                                  textAlign : TextAlign.center,
                                  style :TextStyle(
                                    fontSize : 16,
                                    fontFamily: "Nunito Sans",
                                    fontWeight  :FontWeight.w400,
                                    color :grey2.value,

                                  )),
                            ],
                          ),
                          SizedBox(
                            height: 32,
                          ),
                         Container(

                             width: 135,
                             child: Image.asset("assets/images/fivestar.png")),
                          SizedBox(
                            height: 32,
                          ),
                         Row(
                           mainAxisAlignment: MainAxisAlignment.center,
                           children: [
                             Container(
                               height: 56,
                               width: 136,
                               decoration: BoxDecoration(
                                 color: lightGrey.value,
                                 borderRadius: BorderRadius.circular(8)
                               ),
                               child: Center(
                                 child: Text(
                                     "No",
                                     style :TextStyle(
                                       fontSize : 16,
                                       fontFamily: "Nunito Sans",
                                       fontWeight  :FontWeight.w600,
                                       color :darkGrey.value,

                                     )),
                               ),
                             ),
                             SizedBox(width: 16,),
                             Container(
                               height: 56,
                               width: 136,
                               decoration: BoxDecoration(
                                   color: primaryColor.value,
                                   borderRadius: BorderRadius.circular(8)
                               ),
                               child: Center(
                                 child: Text(
                                     "Yes",
                                     style :TextStyle(
                                       fontSize : 16,
                                       fontFamily: "Nunito Sans",
                                       fontWeight  :FontWeight.w600,
                                       color :background.value,

                                     )),
                               ),
                             ),

                           ],
                         ),
                          SizedBox(
                            height: 32,
                          ),

                        ],
                      ),
                    ),
                  ),
                ),
              )












            ],
          ),
        ),
      ),
    );
  }

}
class NoGlowScrollBehavior extends ScrollBehavior {
  @override
  Widget buildOverscrollIndicator(
      BuildContext context, Widget child, ScrollableDetails details) {
    return child;
  }
}
