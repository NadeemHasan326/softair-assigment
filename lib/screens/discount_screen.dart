import 'package:flutter/material.dart';
import 'package:softair_assignment/constants/color_constant.dart';
import 'package:softair_assignment/constants/font_constant.dart';

class DiscountScreen extends StatelessWidget {
  const DiscountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstant.whiteColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Discount screen",
              style: TextStyle(
                fontFamily: FontConstant.fustat,
                color: ColorConstant.blackColor,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
