/// File Name : controller.dart
/// Created by: Jigar Bhakhar
/// Created Date : 20-Nov-2023
/// Purpose : for Change State using Provider
import 'package:flutter/material.dart';

import '../../API/Product/entity/product_list_response.dart';

/// Product TAB ENUM
enum Tabs { home, product,cart,account }

enum ProductStatusTab { delivered, processing, cancelled, refunded }

enum CheckoutTab { address, shipping, payment }

/// Product TAB Changing CLASS Notifier
class HomeTabController extends ChangeNotifier {
  var bottomNavIndex = 0;
  var currentProductTab = Tabs.home;

  void changeProductTab(newProductTab, index) {
    currentProductTab = newProductTab;
    bottomNavIndex = index;
    notifyListeners();
  }
}

/// delivered / processing / cancelled Tab Controller
class MyOrdersController extends ChangeNotifier {
  int value = 0;

  void changeOrdersTab(int index) {
    value = index;
    notifyListeners();
  }
}

///Product View Status
class MyOrderStatus extends ChangeNotifier {
  var currentProductStatusTab = ProductStatusTab.delivered;

  void changeProductStatusTab(newProductTab) {
    currentProductStatusTab = newProductTab;
    notifyListeners();
  }
}

/// Address / Shipping / Payment Tab Controller
class MyCheckoutController extends ChangeNotifier {
  var checkoutTabIndex = 0;
  var checkoutTabName = CheckoutTab.address;

  void changeCheckoutTab(index, newCheckoutTab) {
    checkoutTabIndex = index;
    checkoutTabName = newCheckoutTab;
    notifyListeners();
  }
}

///Get Category Id
class GetCategoryId extends ChangeNotifier {
  String categoryId = "";

  void changeCategoryId(String id) {
    categoryId = id;
    notifyListeners();
  }
}

class WishListProduct extends ChangeNotifier {
  List<ProductDetail> wishList1 = [];

  void listenWishlist(List<ProductDetail> list) {
    wishList1 = list;
    notifyListeners();
  }
}
