import 'package:flutter/material.dart';
import 'package:nextshop/Constants/colors.dart';
class CustomButton extends StatelessWidget {
  final String? title;
  final VoidCallback? onTap;
   CustomButton({super.key,this.title,this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: 56,
        decoration: BoxDecoration(

          color: primaryColor.value,
          borderRadius: BorderRadius.circular(10)
        ),
        child: Center(
          child: Text(
              "$title",
              textAlign : TextAlign.center,
              style :TextStyle(
                fontSize : 16,
                fontFamily: "Nunito Sans",
                fontWeight  :FontWeight.w600,
                color :lightGrey.value,

              )
          ),
        ),
      ),
    );
  }
}


