import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:treak_and_trail/Base/rest_client.dart';
import 'package:treak_and_trail/Constraints/rest_constants.dart';

import '../entity/Remove_wishlist_product_response.dart';

class RemoveWishlistProductDS{
  Stream<RemoveWishlistProductResponse> removeDs({required String uid,required String pid}){
    return RestClient().
    dio().
    post(
        RestConstants.removeWishlist,
        data: {
          "user_id":uid,
          "product_ids":pid,
          "consumer_key": RestConstants.consumerKey,
          "consumer_secret": RestConstants.consumerSecret
        },
      options:Options(headers:
        {
          "Content-Type": "application/json",
          "Accept": "*/*"
        }),
          )
        .asStream().map((response) {
      return RemoveWishlistProductResponse.fromJson(response.data);
    });
  }
}