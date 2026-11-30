import 'package:flutter/material.dart';
import 'package:treak_and_trail/Constraints/color_constraint.dart';
import 'package:treak_and_trail/Screen/cart/cart_screen.dart';
import 'package:treak_and_trail/Screen/home/HomeScreen.dart';
import 'package:treak_and_trail/Screen/profile/profile_screen.dart';
import 'package:provider/provider.dart';

import '../../Constraints/image_constraint.dart';
import '../NotifyListener/controller.dart';
import '../product/example/product_list.dart';

class BottomNavigationBarExample extends StatefulWidget {
  const BottomNavigationBarExample({Key? key}) : super(key: key);

  @override
  State<BottomNavigationBarExample> createState() =>
      _BottomNavigationBarExampleState();
}

class _BottomNavigationBarExampleState
    extends State<BottomNavigationBarExample> {
  int _selectedIndex = 0;
  static const TextStyle optionStyle =
      TextStyle(fontSize: 30, fontWeight: FontWeight.bold);
  static const List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),
    ProductListScreen(),
    CartScreen(),
    ProfileScreen(),
    // ProductListScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      ///page view
      body: Provider.of<HomeTabController>(context, listen: true)
          .bottomNavIndex ==
          0
          ? const HomeScreen()
          : Provider.of<HomeTabController>(context, listen: true)
          .bottomNavIndex ==
          1
          ? const ProductListScreen()
          : Provider.of<HomeTabController>(context, listen: true)
          .bottomNavIndex ==
          2
          ? const CartScreen()
          : const ProfileScreen(),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xffE1E1E1)),
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(15),
            topLeft: Radius.circular(15),
          ),
        ),
        height: 55,
        // color: AppColors.blackColor,
        child: Row(
          children: [
            ///home icon & text & Navigation
            Expanded(
              child: InkWell(
                highlightColor: Colors.white,
                splashColor: Colors.white,
                onTap: () {
                  ///home screen
                  Provider.of<HomeTabController>(context, listen: false)
                      .changeProductTab(Tabs.home, 0);
                },
                child: Image.asset(
                  ImageConstraint.home,
                  height: 25,
                  width: 25,
                  color: Provider.of<HomeTabController>(context, listen: true).bottomNavIndex == 0 ? AppColors.slideActiveColor : AppColors.inActiveColor,
                ),
              ),
            ),

            ///categories icon & text & navigation
            Expanded(
              child: InkWell(
                highlightColor: Colors.white,
                splashColor: Colors.white,
                onTap: () {
                  /// Product screen
                  Provider.of<HomeTabController>(context, listen: false)
                      .changeProductTab(Tabs.product, 1);
                },
                child: Image.asset(
                  ImageConstraint.product,
                  height: 20,
                  width: 20,
                  color: Provider.of<HomeTabController>(context, listen: true).bottomNavIndex == 1 ? AppColors.slideActiveColor : AppColors.inActiveColor,
                ),
              ),
            ),

            ///shop icon & text & navigation
            Expanded(
              child: InkWell(
                highlightColor: Colors.white,
                splashColor: Colors.white,
                onTap: () {
                  /// Cart screen
                  Provider.of<HomeTabController>(context, listen: false)
                      .changeProductTab(Tabs.cart, 2);
                },
                child: Image.asset(
                  ImageConstraint.cart,
                  height: 25,
                  width: 25,
                  color: Provider.of<HomeTabController>(context, listen: true).bottomNavIndex == 2 ? AppColors.slideActiveColor : AppColors.inActiveColor,
                ),
              ),
            ),

            ///wishlist icon & text & navigation
            Expanded(
              child: InkWell(
                highlightColor: Colors.white,
                splashColor: Colors.white,
                onTap: () {
                  /// Account screen
                  Provider.of<HomeTabController>(context, listen: false)
                      .changeProductTab(Tabs.account, 3);
                },
                child: Image.asset(
                  ImageConstraint.account,
                  height: 25,
                  width: 25,
                  color: Provider.of<HomeTabController>(context, listen: true).bottomNavIndex == 3 ? AppColors.slideActiveColor : AppColors.inActiveColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
