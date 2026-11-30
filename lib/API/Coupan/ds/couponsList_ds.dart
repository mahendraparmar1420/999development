


// import 'package:dio/dio.dart';
//
// import '../../../../main.dart';
// import '../../../Constraints/rest_constants.dart';
// import '../../../base/rest_client.dart';
// import 'ProductListResponse.dart';
//
//
// class ProductListDs {
//   Stream<ProductListResponse> productListDS() {
//     return RestClient()
//         .dio()
//         .get(
//           "${RestConstants.productList}",
//           options: Options(headers: {
//             "Content-Type": "application/json",
//             // "Authorization":
//             //     "Bearer ${SharedPreference.localStorage.getString(SharedPrefConstraint.token)}",
//           }),
//         )
//         .asStream()
//         .map(
//       (response) {
//         return ProductListResponse.fromJson(response.data);
//       },
//     );
//   }
// }

import 'package:dio/dio.dart';
import 'dart:convert';

import '../../../../main.dart';
import '../../../Constraints/rest_constants.dart';
import '../../../base/rest_client.dart';
import '../entity/couponsList_response.dart';

class CouponsListDs {
  Stream<List<CouponsListResponse>> couponsListDS() {
    return RestClient()
        .dio()
        .get(
      "https://999automotive.com.au/wp-json/wc/v3/coupons?consumer_key=ck_24e167da8646c2202aed8d017eb1f0d2b1db4781&consumer_secret=cs_270e1ce84426819985b16ff278ba22b26f067913",
      // "${RestConstants.productList}search=${search}&consumer_key=ck_24e167da8646c2202aed8d017eb1f0d2b1db4781&consumer_secret=cs_270e1ce84426819985b16ff278ba22b26f067913",
      options: Options(headers: {
        "Content-Type": "application/json",
        // "Authorization": "Bearer ${SharedPreference.localStorage.getString(SharedPrefConstraint.token)}",
      }),
    ).asStream()
        .map((response) {
      try{
        if (response.data != null) {
          print(response.data);
          var dynamicData = response.data as dynamic;
          List<CouponsListResponse> couponsList = List<CouponsListResponse>.from(dynamicData.map((item) =>
              CouponsListResponse.fromJson(item)));
          print("DecodeData--->${couponsList.length}");
          return couponsList;
          //  return [];
        }
        else {
          return [];
        }
      }catch(e){
        print("Erorrr---------->$e");
        return [];
      }
    });
  }
}

