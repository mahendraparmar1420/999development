import 'package:dio/dio.dart';
import 'package:treak_and_trail/Base/rest_client.dart';
import 'package:treak_and_trail/Constraints/rest_constants.dart';
import '../entity/selected_product_response.dart';

class GetProductDs {
  Stream<List<SlectedProductResponse>> getProductDs(String slug) {
    return RestClient()
        .dio()
        .get(
      // RestConstants.paymentGateways,
        "https://999automotive.com.au/wp-json/wc/v3/get-products-by-taxonomy?slug=$slug",
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Accept": "*/*",
          },
        ),
        queryParameters: {
          "consumer_key": RestConstants.consumerKey,
          "consumer_secret": RestConstants.consumerSecret,
        })
        .asStream()
        .map((response) {
      try{

        List<SlectedProductResponse> data = (response.data as List<dynamic>).map((data) {
          return SlectedProductResponse.fromJson(data);
        }).toList();

        return data;
      }catch(e){
        print("GetProductError---->${e.toString()}");
        return [];
      }

    });
  }
}
