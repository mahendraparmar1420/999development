import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:treak_and_trail/Screen/wishlist/remove_product_wishlist_api/removeProduct_response.dart';

import '../../../../Constraints/rest_constants.dart';
import '../../../../base/rest_client.dart';

class RemoveProductWishlistDs {
  Stream<RemoveProductWishlistResponse?> removeProductWishlistDS() {
    return RestClient()
        .dio()
        .post(
      "https://999automotive.com.au/wp-json/wc/v3/remove-wishlist-products?user_id=1&product_ids=13457&consumer_key=ck_24e167da8646c2202aed8d017eb1f0d2b1db4781&consumer_secret=cs_270e1ce84426819985b16ff278ba22b26f067913",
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
          // List<RemoveProductWishlistResponse> RemoveProductWishlist = List<RemoveProductWishlistResponse>.from(dynamicData.map((item) => RemoveProductWishlistResponse.fromJson(item)));
          // RemoveProductWishlistResponse RemoveProductWishlist = RemoveProductWishlistResponse.fromJson(dynamicData);
          //RemoveProductWishlistResponse RemoveProductWishlist = RemoveProductWishlistResponse.fromJson(json.decode(dynamicData));
          //  print("DecodeData--->${dynamicData}");
          var encodeData = json.encode(response.data);
          var jsonMap = json.decode(encodeData);

          RemoveProductWishlistResponse removeProductWishlistResponse = RemoveProductWishlistResponse.fromJson(jsonMap);

          return removeProductWishlistResponse;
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

