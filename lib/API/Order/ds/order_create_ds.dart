import 'package:dio/dio.dart';
import 'package:treak_and_trail/API/Order/entity/order_create_response.dart';

import '../../../Base/rest_client.dart';
import '../../../Constraints/rest_constants.dart';
import '../entity/order_create_request.dart';

class OrderCreateDS {
  Stream<OrderCreateResponse> orderCreateDS({required OrderRequest orderRequest}) {
    return RestClient()
        .dio()
        .post(RestConstants.getAllOrders,
            data: orderRequest.toJson(),
            options: Options(headers: {"Content-Type": "application/json", "Accept": "*/*"}),
            queryParameters: {
              "consumer_key": RestConstants.consumerKey,
              "consumer_secret": RestConstants.consumerSecret,
            })
        .asStream()
        .map((response) {
          // if (response.data['code'] == null) {
          //   Map<String, dynamic> map = {
          //     "code": "200",
          //     "orderList": response.data
          //   };
          //   print("Response..........$map");
          //   return OrderCreateResponse.fromJson(map);
          // } else {
          return OrderCreateResponse.fromJson(response.data);
          // }
        });
  }
}
