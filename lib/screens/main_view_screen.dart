import 'package:flutter/material.dart';
import 'package:softair_assignment/constants/color_constant.dart';
import 'package:softair_assignment/models/footer_model.dart';
import 'package:softair_assignment/screens/discount_screen.dart';
import 'package:softair_assignment/screens/home_screen.dart';
import 'package:softair_assignment/screens/order_screen.dart';
import 'package:softair_assignment/screens/profile_screen.dart';
import 'package:softair_assignment/screens/tests_screen.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:softair_assignment/utils/utils.dart';

class MainViewScreen extends StatefulWidget {
  const MainViewScreen({super.key});

  @override
  State<MainViewScreen> createState() => _MainViewScreenState();
}

class _MainViewScreenState extends State<MainViewScreen> {
  int _selectedIndex = 0;

  final List<IconData> icons = [
    Icons.home,
    Icons.shopping_bag,
    Icons.percent,
    Icons.science,
    Icons.person,
  ];

  final List<String> labels = ['Home', 'Order', 'Offers', 'Tests', 'Profile'];

  List<Widget> screenList = [
    HomeScreen(),
    OrderScreen(),
    DiscountScreen(),
    TestsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: ColorConstant.whiteColor,
      bottomNavigationBar: Utils().showBottomNavigationBarFromPlugin
          ? _showBottomNavigationBarFromPlugin()
          : _buildNavigationBar(width),
      body: screenList[_selectedIndex],
    );
  }

  Widget _showBottomNavigationBarFromPlugin() {
    return CurvedNavigationBar(
      color: ColorConstant.charcoalBlue,
      backgroundColor: ColorConstant.whiteColor,
      buttonBackgroundColor: ColorConstant.charcoalBlue,
      animationDuration: Duration(milliseconds: 500),
      onTap: (int index) {
        _selectedIndex = index;
        setState(() {});
      },
      items: [
        Icon(Icons.home, size: 33, color: ColorConstant.keppel),
        Icon(Icons.shopping_bag, size: 33, color: ColorConstant.keppel),
        Icon(Icons.percent, size: 33, color: ColorConstant.keppel),
        Icon(Icons.science, size: 33, color: ColorConstant.keppel),
        Icon(Icons.person, size: 33, color: ColorConstant.keppel),
      ],
    );
  }

  Widget _buildNavigationBar(double width) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 70,
          decoration: BoxDecoration(color: ColorConstant.charcoalBlue),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(icons.length, (index) {
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedIndex = index;
                  });
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (_selectedIndex != index)
                      Icon(icons[index], color: Color(0xFF31B682), size: 28),
                    if (_selectedIndex == index) SizedBox(height: 28),
                  ],
                ),
              );
            }),
          ),
        ),
        Positioned(
          bottom: 40,
          left: width / 5 * _selectedIndex + (width / 10) - 30,
          child: Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: ColorConstant.keppel,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Icon(
              icons[_selectedIndex],
              color: ColorConstant.charcoalBlue,
              size: 33,
            ),
          ),
        ),
        Positioned(
          bottom: 10,
          left: width / 5 * _selectedIndex + (width / 10) - 20,
          child: Text(
            labels[_selectedIndex],
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
