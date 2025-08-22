import 'package:flutter/material.dart';
import 'package:softair_assignment/constants/color_constant.dart';
import 'package:softair_assignment/constants/font_constant.dart';
import 'package:softair_assignment/utils/utils.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstant.whiteColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              Utils().showBottomNavigationBarFromPlugin
                  ? "Plugin footer on"
                  : "Custom footer on",
              style: TextStyle(
                fontFamily: FontConstant.fustat,
                color: ColorConstant.blackColor,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 5),
            Switch(
              value: Utils().showBottomNavigationBarFromPlugin,
              onChanged: (value) {
                Utils.updateBottomNavigatioBar(showfromPlugin: value);
                setState(() {});
              },
            ),
            SizedBox(height: 5),
            Text(
              "Please tab on any footer after switching the toggle",
              style: TextStyle(
                fontFamily: FontConstant.fustat,
                color: ColorConstant.blackColor,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 70),
            Text(
              "Profile screen",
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
