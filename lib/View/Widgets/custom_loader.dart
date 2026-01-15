import 'package:flutter/material.dart';
import 'package:nextshop/Constants/colors.dart';

class CustomLoader extends StatelessWidget {
  const CustomLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(
        color: primaryColor.value,
        strokeCap: StrokeCap.round,
        strokeWidth: 8,
      ),
    );
  }
}
