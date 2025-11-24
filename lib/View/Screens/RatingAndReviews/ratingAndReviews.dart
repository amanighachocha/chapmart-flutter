import 'package:flutter/material.dart';

import '../../../Constants/colors.dart';
class RatingAndReviews extends StatelessWidget {
  const RatingAndReviews({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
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
              Text("Order Id #45678",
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
        ],
      ),
    );
  }
}
