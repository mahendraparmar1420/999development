import 'package:dio/dio.dart';
import 'package:treak_and_trail/API/Order/entity/order_detail_response.dart';
import 'package:treak_and_trail/Base/rest_client.dart';
import 'package:treak_and_trail/Constraints/rest_constants.dart';

class OrderDetailDs {
  Stream<OrderDetailResponse> orderDetailDs({required String id}) {
    return RestClient()
        .dio()
        .get("${RestConstants.getAllOrders}/$id",
            options: Options(headers: {"Content-Type": "application/json", "Accept": "*/*"}),
            queryParameters: {
              "consumer_key": RestConstants.consumerKey,
              "consumer_secret": RestConstants.consumerSecret,
            })
        .asStream()
        .map((response) {
          if (response.data['code'] == null) {
            Map<String, dynamic> map = {"code": "200", "orderList": response.data};
            print("Response..........$map");
            return OrderDetailResponse.fromJson(map);
          } else {
            return OrderDetailResponse.fromJson(response.data);
          }
        });
  }
}
