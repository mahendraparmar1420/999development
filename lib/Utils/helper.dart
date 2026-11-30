import 'package:flutter/material.dart';
import 'package:treak_and_trail/data/local/database_manager.dart';
import 'package:intl/intl.dart';

class Helper{

 /* static Future<double> getTotalProductPriceByNumberOfQuantity() async {
    var cartList = await DatabaseManager.getProductCartList();
    if(cartList.isNotEmpty){
      return cartList.map<double>((m)  {
        ///return double.parse("${(convertStringToDouble(m.productPrice??"0.0")*m.productQuantity)}");
        //return double.parse(((m.price??0)*(m.quantity??0)).toString());
       //return double.parse("${m.productQuantity}"*int.parse("${m.productPrice}"));

        return m.productPrice??0;
      }).reduce((a,b )=>a+b);
    }
    return 0;
  }*/

  static String convertISTTODateString(String originalDateString){

    if(originalDateString.isNotEmpty){
      return DateFormat('dd-MM-yyyy').format(DateTime.parse(originalDateString));
    }
    else{
      return originalDateString;
    }
  }

  static Future<double> getTotalProductPriceByNumberOfQuantity() async {
    var cartList = await DatabaseManager.getProductCartList();
    if (cartList.isNotEmpty) {
      return cartList.map<double>((m) {
        double productPrice = convertPrice(m.price ??0.0);
        int productQuantity = m.productQuantity ?? 0;

        return productPrice * productQuantity;
      }).reduce((a, b) => a + b);
    }
    return 0.0;
  }

  static double convertPrice(dynamic originalPrice) {
    if (originalPrice is int || originalPrice is double || (originalPrice is String && originalPrice.isNotEmpty)) {
      double finalPrice;

      if (originalPrice is String) {
        finalPrice = double.tryParse(originalPrice) ?? 0.0;
      } else {
        finalPrice = originalPrice.toDouble();
      }

      return finalPrice;
    } else {
      return 0.0;
    }
  }


  // static Future<double> getTotalProductPriceByNumberOfQuantity() async {
  //   var cartList = await DatabaseManager.getProductCartList();
  //   if (cartList.isNotEmpty) {
  //     return (cartList.map<double>((m) {
  //       double productPrice = (m.price ?? 0.0) as double; // Explicit cast
  //       int productQuantity = (m.productQuantity ?? 0); // Explicit cast
  //
  //       return productPrice * productQuantity;
  //     })).reduce((a, b) => a + b);
  //   }
  //   return 0.0;
  // }


  static customSnackBar(BuildContext context, String message,
      {bool isSuccess = false, SnackBarBehavior? behaviour}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        behavior: behaviour,
        content: Text(message),
        backgroundColor: isSuccess ? Colors.green : Colors.red,
        duration: const Duration(seconds: 3)));
  }
}