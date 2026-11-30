import 'package:dio/dio.dart';
import 'package:treak_and_trail/Base/rest_client.dart';
import 'package:treak_and_trail/Constraints/rest_constants.dart';

import '../entity/Return_wishlist_information_response.dart';

class ReturnWishlistInformationDS{
  
  Stream<ReturnWishlistInformationResponse> wishlistDs({required String uid}){
    return RestClient()
        .dio()
        .get(
        RestConstants.wishlist,
        options: Options(headers: {"Content-Type": "application/json", "Accept": "*/*"}),
      queryParameters: {
          "user_id":uid,
        "consumer_key": RestConstants.consumerKey,
        "consumer_secret": RestConstants.consumerSecret
      }
    ).asStream().map((response) {
        return ReturnWishlistInformationResponse.fromJson(response.data);
    });
  }
  
}