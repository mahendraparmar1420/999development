import 'package:dio/dio.dart';
import 'package:treak_and_trail/Base/rest_client.dart';
import 'package:treak_and_trail/Constraints/rest_constants.dart';

import '../entity/get_shipping_method_request.dart';
import '../entity/get_shipping_method_response.dart';

class GetShippingMethodDs{
  Stream<GetShippingMethodResponse> shippingDs({required GetShippingMethodRequest getShippingMethodRequest}){
    return RestClient()
        .dio()
        .post(
        // RestConstants.shippingMethods,
      "https://999automotive.com.au/wp-json/api/flutter_woo/shipping_methods",
        data: getShippingMethodRequest.toJson(),
      options: Options(
        headers: {"Content-Type": "application/json", "Accept": "*/*"},
      ),
      queryParameters: {
        "consumer_key": RestConstants.consumerKey,
        "consumer_secret": RestConstants.consumerSecret,
      }
    ).asStream().map((response)  {
      if (response.data is List<dynamic>) {
        Map<String, dynamic> map = {
          "code": "200",
          "shippingList": response.data
        };
        print("response--------->${response}");
        return GetShippingMethodResponse.fromJson(map);
      } else {
        return GetShippingMethodResponse.fromJson(response.data);
      }
    });
  }
}