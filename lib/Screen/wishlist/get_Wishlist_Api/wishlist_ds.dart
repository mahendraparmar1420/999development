import 'package:dio/dio.dart';
import 'package:treak_and_trail/Screen/wishlist/get_Wishlist_Api/wishlist_response.dart';
import '../../../base/rest_client.dart';

class WishlistDs {
  Stream<List<WishlistResponse>> wishlistDS() {
    return RestClient().dio().get(
      "https://999automotive.com.au/wp-json/wc/v3/wishlist?user_id=1&consumer_key=ck_24e167da8646c2202aed8d017eb1f0d2b1db4781&consumer_secret=cs_270e1ce84426819985b16ff278ba22b26f067913",
      options: Options(headers: {
        "Content-Type": "application/json",
      }),
    ).asStream().map((response) {
      try {
        if (response.data != null) {
          print(response.data);

          // Parse the data
          WishlistResponse wishlistResponse =
          WishlistResponse.fromJson(response.data);

          // Extract productIds from WishlistResponse
          List<dynamic> dynamicProductIds = wishlistResponse.data['products'];

          // Map dynamicProductIds to WishlistResponse objects
          List<WishlistResponse> wishlist = dynamicProductIds
              .map((productId) => WishlistResponse(data: {'products': [productId.toString()]}))
              .toList();

          print("DecodeData--->${wishlist.length}");
          print("DecodeData--->${wishlist[0].data}");
          return wishlist;
        } else {
          return [];
        }
      } catch (e) {
        print("Error---------->$e");
        return [];
      }
    });
  }
}
