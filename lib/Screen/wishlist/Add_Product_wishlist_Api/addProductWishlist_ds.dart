import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../Constraints/rest_constants.dart';
import '../../../../base/rest_client.dart';
import 'addProductWishlist_response.dart';

class AddProductWishlistDs {
  Stream<AddProductWishlistResponse?> addProductWishlistDS(String productId) {
    return RestClient()
        .dio()
        .post(
      "https://999automotive.com.au/wp-json/wc/v3/add-wishlist-products?user_id=1&product_ids=${productId}&consumer_key=ck_24e167da8646c2202aed8d017eb1f0d2b1db4781&consumer_secret=cs_270e1ce84426819985b16ff278ba22b26f067913",
      options: Options(headers: {
        "Content-Type": "application/json",
        // "Authorization": "Bearer ${SharedPreference.localStorage.getString(SharedPrefConstraint.token)}",
      }),
    ).asStream()
        .map((response) {
      try{
        if (response.data != null) {
          print(response.data);
          // var dynamicData = response.data as Map<String,dynamic>;
          // List<AddProductWishlistResponse> AddProductWishlist = List<AddProductWishlistResponse>.from(dynamicData.map((item) => AddProductWishlistResponse.fromJson(item)));
          // AddProductWishlistResponse AddProductWishlist = AddProductWishlistResponse.fromJson(dynamicData);
          //AddProductWishlistResponse AddProductWishlist = AddProductWishlistResponse.fromJson(json.decode(dynamicData));
          //  print("DecodeData--->${dynamicData}");
          var encodeData = json.encode(response.data);
          var jsonMap = json.decode(encodeData);

          AddProductWishlistResponse addProductWishlistResponse = AddProductWishlistResponse.fromJson(jsonMap);

          return addProductWishlistResponse;
          //  return [];
        }
        else {
          return null;
        }
      }catch(e){
        print("Erorrr---------->$e");
        return null;
      }
    });
  }
}

