import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nextshop/View/Screens/AddReview/addReview.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:smooth_star_rating_null_safety/smooth_star_rating_null_safety.dart';

import '../../../Constants/colors.dart';
class CompletedOrderDetail extends StatefulWidget {
  final String orderId;


  CompletedOrderDetail({super.key,required this.orderId});

  @override
  State<CompletedOrderDetail> createState() => _CompletedOrderDetailState();
}

class _CompletedOrderDetailState extends State<CompletedOrderDetail> {
   double rating=4;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                    Text("${widget.orderId}",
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
                  child: Container(
                    child: CustomScrollView(
                      slivers: [
                        SliverList(delegate:
                        SliverChildListDelegate(
                          [
                            Column(
                              children: [

                                Stack(
                                  children: [
                                    Container(
                                      height: 203,
                                      width: MediaQuery.of(context).size.width,
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(16),
                                          color: Color(0xffD9D9D9)
                                      ),
                                      child: Image.asset('assets/images/Rectangle 1393.png',fit: BoxFit.fill,),
                                    ),
                                    Positioned(child: Container(
                                      height: 203,
                                      width: MediaQuery.of(context).size.width,
                                      decoration: BoxDecoration(
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(right: 16.0,top: 16),
                                            child: Container(
                                              height: 24,
                                              width: 91,
                                              decoration: BoxDecoration(
                                                  color: background.value.withOpacity(0.500),

                                                  borderRadius: BorderRadius.circular(6)
                                              ),
                                              child:  Center(
                                                child: Text(
                                                    "Completed",
                                                    textAlign : TextAlign.center,
                                                    style :TextStyle(
                                                      fontSize : 12,
                                                      fontFamily: "Nunito Sans",

                                                      fontWeight  :FontWeight.w400,
                                                      color :background.value,

                                                    )
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ))
                                  ],
                                ),
                                Container(
                                  height: 12,
                                  width:  MediaQuery.of(context).size.width*0.7,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.only(
                                          bottomRight: Radius.circular(16),
                                          bottomLeft: Radius.circular(16)

                                      ),
                                      color:grey3.value.withOpacity(0.6)
                                  ),

                                ),
                                Container(
                                  height: 12,
                                  width:  MediaQuery.of(context).size.width*0.5,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.only(
                                          bottomRight: Radius.circular(16),
                                          bottomLeft: Radius.circular(16)

                                      ),
                                      color:lightGrey.value
                                  ),
                                ),
                                SizedBox(height: 27,),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                        "Smart Watch",
                                        textAlign : TextAlign.center,
                                        style :TextStyle(
                                          fontSize : 25,
                                          fontFamily: "Nunito Sans",

                                          fontWeight  :FontWeight.w400,
                                          color :darkGrey.value,

                                        )
                                    ),


                                  ],
                                ),
                                SizedBox(height: 16,),

                                Row(
                                  children: [
                                    Text(
                                        "Order placed on: ",
                                        textAlign : TextAlign.center,
                                        style :TextStyle(
                                          fontSize : 14,
                                          fontFamily: "Nunito Sans",

                                          fontWeight  :FontWeight.w400,
                                          color :darkGrey.value,

                                        )
                                    ),
                                    Text(
                                        "19 Aug, 2023, 16:45:27",
                                        textAlign : TextAlign.center,
                                        style :TextStyle(
                                          fontSize : 12,
                                          fontFamily: "Nunito Sans",

                                          fontWeight  :FontWeight.w400,
                                          color :grey2.value,

                                        )
                                    ),
                                  ],
                                ),
                                SizedBox(height: 24,),
                                Row(
                                  children: [
                                    Flexible(
                                      child: Text(
                                          "Lorem ipsum dolor sit amet consectetur. Urna fringilla a amet aliquam odio ut pretium. Praesent viverra habitant velit mattis in sodales cursus facilisi aliquet. ",
                                          textAlign : TextAlign.start,
                                          style :TextStyle(
                                            fontSize : 14,
                                            fontFamily: "Nunito Sans",

                                            fontWeight  :FontWeight.w400,
                                            color :darkGrey.value,

                                          )
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 24,),


                                Divider(
                                  height: 1,
                                  color: lightGrey.value,
                                  thickness: 2,
                                ),
                                SizedBox(height: 24,),
                                Row(
                                  children: [
                                    Text(
                                        "Paid Through ",
                                        textAlign : TextAlign.center,
                                        style :TextStyle(
                                          fontSize : 16,
                                          fontFamily: "Nunito Sans",

                                          fontWeight  :FontWeight.w400,
                                          color :grey3.value,

                                        )
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10,),

                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          height: 16,
                                          width: 25.8,
                                          child: Image.asset("assets/images/masterCard.png"),
                                        ),
                                        SizedBox(width: 6,),
                                        Text(
                                            "89** **** **** 1234",
                                            textAlign : TextAlign.center,
                                            style :TextStyle(
                                              fontSize : 16,
                                              fontFamily: "Nunito Sans",

                                              fontWeight  :FontWeight.w600,
                                              color :darkGrey.value,

                                            )
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [

                                        Text(
                                            "\$ 37.99",
                                            textAlign : TextAlign.center,
                                            style :TextStyle(
                                              fontSize : 25,
                                              fontFamily: "Nunito Sans",

                                              fontWeight  :FontWeight.w600,
                                              color :darkGrey.value,

                                            )
                                        ),
                                      ],
                                    ),




                                  ],
                                ),
                                SizedBox(height: 24,),
                                Divider(
                                  height: 1,
                                  color: lightGrey.value,
                                  thickness: 2,
                                ),
                                SizedBox(height: 24,),



                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [

                                    Text("Reviews Summary",
                                        textAlign: TextAlign.center,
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
                                Container(
                                  height: 130,
                                  width: MediaQuery.of(context).size.width,
                                  child: Row(
                                    children: [
                                      Column(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Text("5",

                                                  style: TextStyle(
                                                    fontSize: 14,
                                                    fontFamily: "Nunito Sans",
                                                    fontWeight: FontWeight.w400,
                                                    color: grey3.value,
                                                  )),
                                              LinearPercentIndicator(
                                                barRadius: Radius.circular(2),
                                                width: MediaQuery.of(context).size.width*0.6,
                                                lineHeight: 8.0,
                                                percent: 1.0,
                                                backgroundColor: lightGrey.value,
                                                progressColor: Color(0xffEDB539),
                                              ),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              Text("4",

                                                  style: TextStyle(
                                                    fontSize: 14,
                                                    fontFamily: "Nunito Sans",
                                                    fontWeight: FontWeight.w400,
                                                    color: grey3.value,
                                                  )),
                                              LinearPercentIndicator(
                                                barRadius: Radius.circular(2),
                                                width: MediaQuery.of(context).size.width*0.6,
                                                lineHeight: 8.0,
                                                percent: 0.8,
                                                backgroundColor: lightGrey.value,
                                                progressColor: Color(0xffEDB539),
                                              ),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              Text("3",

                                                  style: TextStyle(
                                                    fontSize: 14,
                                                    fontFamily: "Nunito Sans",
                                                    fontWeight: FontWeight.w400,
                                                    color: grey3.value,
                                                  )),
                                              LinearPercentIndicator(
                                                barRadius: Radius.circular(2),
                                                width: MediaQuery.of(context).size.width*0.6,
                                                lineHeight: 8.0,
                                                percent: 0.6,
                                                backgroundColor: lightGrey.value,
                                                progressColor: Color(0xffEDB539),
                                              ),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              Text("2",

                                                  style: TextStyle(
                                                    fontSize: 14,
                                                    fontFamily: "Nunito Sans",
                                                    fontWeight: FontWeight.w400,
                                                    color: grey3.value,
                                                  )),
                                              LinearPercentIndicator(
                                                barRadius: Radius.circular(2),
                                                width: MediaQuery.of(context).size.width*0.6,
                                                lineHeight: 8.0,
                                                percent: 0.4,
                                                backgroundColor: lightGrey.value,
                                                progressColor: Color(0xffEDB539),
                                              ),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              Text("1",

                                                  style: TextStyle(
                                                    fontSize: 14,
                                                    fontFamily: "Nunito Sans",
                                                    fontWeight: FontWeight.w400,
                                                    color: grey3.value,
                                                  )),
                                              LinearPercentIndicator(
                                                barRadius: Radius.circular(2),
                                                width: MediaQuery.of(context).size.width*0.6,
                                                lineHeight: 8.0,
                                                percent: 0.2,
                                                backgroundColor: lightGrey.value,
                                                progressColor: Color(0xffEDB539),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      Container(
                                        width: 85,
                                        height: 130,
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Column(
                                              children: [
                                                Row(
                                                  children: [
                                                    Icon(Icons.star,size: 22,color: Color(0xffEDB539),),
                                                    SizedBox(width: 3,),
                                                    Text("4.8",
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                          fontSize: 24,
                                                          fontFamily: "Nunito Sans",
                                                          fontWeight: FontWeight.w400,
                                                          color: darkGrey.value,
                                                        )),
                                                  ],
                                                ),
                                                Text("130 Reviews",
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                      fontFamily: "Nunito Sans",
                                                      fontWeight: FontWeight.w400,
                                                      color: grey2.value,
                                                    )),
                                              ],
                                            ),
                                            Column(
                                              children: [
                                                Row(
                                                  children: [

                                                    Text("88%",
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                          fontSize: 24,
                                                          fontFamily: "Nunito Sans",
                                                          fontWeight: FontWeight.w400,
                                                          color: darkGrey.value,
                                                        )),
                                                  ],
                                                ),
                                                Text("Recommended",
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                      fontFamily: "Nunito Sans",
                                                      fontWeight: FontWeight.w400,
                                                      color: grey2.value,
                                                    )),
                                              ],
                                            )

                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                SizedBox(height: 24,),
                                Divider(
                                  height: 1,
                                  color: lightGrey.value,
                                  thickness: 2,
                                ),
                                SizedBox(height: 24,),



                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [

                                    Text("Recent Reviews",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontFamily: "Nunito Sans",
                                          fontWeight: FontWeight.w600,
                                          color: darkGrey.value,
                                        )),
                                  ],
                                ),

                                SizedBox(height: 24,),




                              ],
                            ),

                          ]

                        )
                        ),
                        SliverList(delegate: SliverChildBuilderDelegate(
                          childCount: 2,
                          (context, index) =>   Padding(
                            padding: const EdgeInsets.only(bottom: 18.0),
                            child: Container(
                              width: MediaQuery.of(context).size.width,
                              child:
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(height: 32,width: 32,
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: lightGrey.value
                                    ),
                                    child: Image.asset("assets/images/chat3.png"),
                                  ),
                                  SizedBox(width: 8,),
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [

                                                Column(
                                                  children: [
                                                    Text("Kristin Watson",
                                                        style: TextStyle(
                                                          fontSize: 12,
                                                          fontFamily: "Nunito Sans",
                                                          fontWeight: FontWeight.w400,
                                                          color: darkGrey.value,
                                                        )),
                                                    Text("Verified Buyer",
                                                        style: TextStyle(
                                                          fontSize: 12,
                                                          fontFamily: "Nunito Sans",
                                                          fontWeight: FontWeight.w400,
                                                          color: Color(0xff27C19F),
                                                        )),

                                                  ],
                                                )

                                              ],
                                            ),
                                            SmoothStarRating(
                                                allowHalfRating: false,
                                                onRatingChanged: (v) {
                                                  rating = v;
                                                  setState(() {});
                                                },
                                                starCount: 5,
                                                rating: rating,
                                                size: 20.0,
                                                filledIconData: Icons.star,
                                                halfFilledIconData: Icons.star_border,
                                                color: Color(0xffEDB539),
                                                borderColor: grey2.value,
                                                spacing:0.0
                                            )

                                          ],
                                        ),
                                        SizedBox(height: 12,),
                                        Text("Lorem ipsum dolor sit amet consectetur. Mi orci ipsum tincidunt eu neque risus imperdiet amet. Risus varius id non erat faucibus. Sodales cum sit arcu at. Amet faucibus nullam sed scelerisque mauris eu. Enim libero bibendum feugiat adipiscing facilisi id sed felis non est.",
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontFamily: "Nunito Sans",
                                              fontWeight: FontWeight.w400,
                                              color: Color(
                                                  0xff000000
                                              ).withOpacity(0.60),
                                            )),
                                        SizedBox(height: 12,),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              height: 65,
                                              width: 65,
                                              decoration: BoxDecoration(
                                                  color: Colors.grey
                                              ),
                                              child: Image.asset("assets/images/watch.png"),
                                            ),
                                            Container(
                                              height: 65,
                                              width: 65,
                                              decoration: BoxDecoration(
                                                  color: Colors.grey
                                              ),
                                              child: Image.asset("assets/images/w1.png"),
                                            ),
                                            Container(
                                              height: 65,
                                              width: 65,
                                              decoration: BoxDecoration(
                                                color: Colors.grey,

                                              ),
                                              child: Image.asset("assets/images/watch.png",),
                                            ),
                                            Stack(
                                              children: [
                                                Opacity(
                                                  opacity: 0.6,
                                                  child: Container(
                                                    height: 65,
                                                    width: 65,
                                                    decoration: BoxDecoration(
                                                      color: Colors.grey,

                                                    ),
                                                    child: Image.asset("assets/images/w1.png"),
                                                  ),
                                                ),
                                                Positioned(child:  Container(
                                                  height: 65,
                                                  width: 65,
                                                  child: Center(
                                                    child: Text("+ 2",
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                          fontSize: 12,
                                                          fontFamily: "Nunito Sans",
                                                          fontWeight: FontWeight.w400,
                                                          color: background.value,
                                                        )),
                                                  ),
                                                ),)
                                              ],
                                            ),

                                          ],),
                                        SizedBox(height: 12,),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                Text("Helpful ?",
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                      fontFamily: "Nunito Sans",
                                                      fontWeight: FontWeight.w400,
                                                      color: grey2.value,
                                                    )),
                                                SizedBox(width: 10,),
                                                Text("Yes (2)",
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                      fontFamily: "Nunito Sans",
                                                      fontWeight: FontWeight.w400,
                                                      color: grey2.value,
                                                    )),
                                                SizedBox(width: 10,),
                                                Container(

                                                  height: 28,
                                                  width: 1.5,
                                                  color: lightGrey.value,
                                                ),
                                                SizedBox(width: 10,),
                                                Text("NO (0)",
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                      fontFamily: "Nunito Sans",
                                                      fontWeight: FontWeight.w400,
                                                      color: grey2.value,
                                                    )),
                                              ],
                                            ),
                                            Text("Nov 09, 2022",
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  fontFamily: "Nunito Sans",
                                                  fontWeight: FontWeight.w400,
                                                  color: grey2.value,
                                                )),
                                          ],
                                        )


                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )

                        ),),
                        SliverList(delegate: SliverChildListDelegate(
                          [
                            Container(

                              height: 80,
                              width: MediaQuery.of(context).size.width,
                              decoration: BoxDecoration(
                                color: background.value,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                     blurRadius: 5,
                                    spreadRadius: 2,

                                  )
                                ]
                              ),
                              child: Center(
                                child: InkWell(
                                  onTap: (){
                                    Get.to(()=>AddReview(),transition: Transition.rightToLeftWithFade);
                                  },
                                  child: Container(

                                    height: 56,
                                    width: MediaQuery.of(context).size.width,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: primaryColor.value

                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Container(


                                            height: 17.5,
                                            width: 16.5,
                                            child: Image.asset("assets/images/starIcon.png")),
                                        SizedBox(width: 10,),
                                        Text("Add Review",
                                            textAlign: TextAlign.start,
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontFamily: "Nunito Sans",
                                              fontWeight: FontWeight.w600,
                                              color: background.value,
                                            )),


                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            )
                          ]
                        ))



                      ]
                    ),
                  ),
                ),
              ],
            ),
          ),
        )
    );
  }
}
