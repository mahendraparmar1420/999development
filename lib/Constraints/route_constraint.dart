/// File Name : route_constraint.dart
/// Created by: Jigar Bhakhar
/// Created Date : 09-Nov-2023
/// Purpose : All App Screen Route
import 'package:flutter/material.dart';
import 'package:treak_and_trail/Screen/address/checkout_screen.dart';
import 'package:treak_and_trail/Screen/bottomNavigationBar/bottom_Navigation_Bar.dart';
import 'package:treak_and_trail/Screen/categories/categories_screen.dart';
import 'package:treak_and_trail/Screen/profile/edit_profile_screen.dart';
import 'package:treak_and_trail/Screen/selectedProduct/selected_product.dart';
import 'package:treak_and_trail/Screen/wishlist/wishlist_screen.dart';


import '../Screen/SaveAddress/saveAddressScreen.dart';
import '../Screen/home/HomeScreen.dart';
import '../Screen/order/my_order_screen.dart';
import '../Screen/order/order_details_screen.dart';
import '../Screen/product/coupan_screen.dart';
import '../Screen/product/ProductDetail/product_details_screen.dart';
import '../Screen/product/example/product_list.dart';
import '../Screen/product/search_product.dart';
import '../Screen/signin/signin.dart';
import '../Screen/signup/signup.dart';
import '../Screen/success/success_screen.dart';
import '../Screen/welcome/welcome_screen.dart';

class RouteNameConstraint {
  ///All App Route Name
  // static const String splashScreen = "/";
  static const String signInScreen = "/signIn";
  static const String signUpScreen = "/signUp";
  static const String successScreen = "/success";
  static const String bottomNavigationBar = "/bottomNavigationBarExample";
  static const String homeScreen = "/home";
  static const String productDetailsScreen = "/productDetailsScreen";
  static const String productListScreen = "/productList";
  static const String wishListScreen = "/wishList";
  static const String categoriesScreen = "/categories";
  static const String editProfileScreen = "/editProfile";
  static const String myOrderScreen = "/myOrder";
  static const String checkOutScreen = "/checkOut";
  static const String searchScreen = "/search";
  static const String couponScreen = "/coupon";
  static const String oderDetailsScreen = "/oderDetails";
  static const String saveAddressScreen = "/saveAddress";
  static const String selectedProductListScreen = "/selectedProductList";

}

class Routes {
  static Map<String, WidgetBuilder> routes = <String, WidgetBuilder>{
    // RouteNameConstraint.splashScreen : (context) => const WelcomeScreen(),
    RouteNameConstraint.signInScreen : (context) => const SignInScreen(),
    RouteNameConstraint.signUpScreen : (context) => const SignUpScreen(),
    RouteNameConstraint.successScreen : (context) => const SuccessScreen(),
    RouteNameConstraint.homeScreen : (context) => const HomeScreen(),
    RouteNameConstraint.bottomNavigationBar : (context) => const BottomNavigationBarExample(),
    RouteNameConstraint.productDetailsScreen : (context) {
      final arguments = ModalRoute.of(context)?.settings.arguments as Map;
      return ProductDetailsScreen(id:arguments['productId'] ?? "",relatedIds: arguments['relatedIds'] ?? [],); },
    RouteNameConstraint.oderDetailsScreen : (context) {
      final arguments = ModalRoute.of(context)?.settings.arguments as Map;
      return OrderDetailsScreen(arguments['orderId'] );
    },
    RouteNameConstraint.wishListScreen : (context) => const WishListScreen(),
    RouteNameConstraint.categoriesScreen : (context) => const CategoriesScreen(),
    RouteNameConstraint.productListScreen : (context) => const ProductListScreen(),
    RouteNameConstraint.editProfileScreen : (context) => const EditProfileScreen(),
    RouteNameConstraint.myOrderScreen : (context) => const MyOrderScreen(),
    RouteNameConstraint.checkOutScreen : (context) => const CheckOutScreen(),
    RouteNameConstraint.searchScreen : (context) => const SearchScreen(),
    RouteNameConstraint.couponScreen : (context) => const CouponScreen(),
    RouteNameConstraint.saveAddressScreen : (context) => const SaveAddressScreen(),
    RouteNameConstraint.selectedProductListScreen : (context) {
      final arguments = ModalRoute.of(context)?.settings.arguments as Map;
      return SelectedProductListScreen(arguments['slug'] ?? "");

    }
    // => const SelectedProductListScreen(),
    // RouteNameConstraint.wishListScreen : (context) => const WishListScreen(),
    // RouteNameConstraint.oderDetailsScreen : (context) => const OrderDetailsScreen(),
  };

}

