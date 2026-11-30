/// File Name : order_list_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 29-Dec-2023
/// Purpose : Order List DS

import 'package:dio/dio.dart';
import 'package:treak_and_trail/API/Order/entity/order_list_request.dart';

import '../../../Base/rest_client.dart';
import '../../../Constraints/rest_constants.dart';
import '../entity/order_list_response.dart';

class OrderListDs {
  Stream<OrderListResponse> orderDs({required OrderListRequest orderListRequest}) {
    return RestClient()
        .dio()
        .get(
          RestConstants.getAllOrders,
          queryParameters: orderListRequest.toJson(),
          options: Options(headers: {"Content-Type": "application/json", "Accept": "*/*"}),
        )
        .asStream()
        .map((response) {
      if (response.data is List<dynamic>) {
        Map<String, dynamic> map = {"code": "200", "orderList": response.data};
        return OrderListResponse.fromJson(map);
      } else {
        return OrderListResponse.fromJson(response.data);
      }
    });
  }
}
