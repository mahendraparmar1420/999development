import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:treak_and_trail/Screen/order/orderDetails_api/orderdetail_response.dart';
import '../../../../Constraints/rest_constants.dart';
import '../../../../base/rest_client.dart';


class OrderDetailDs {
  Stream<OrderDetailsResponse?> orderDetailDS(String orderId) {
    return RestClient()
        .dio()
        .get(
          "${RestConstants.orderDetails}${orderId}?status=processing&consumer_key=ck_24e167da8646c2202aed8d017eb1f0d2b1db4781&consumer_secret=cs_270e1ce84426819985b16ff278ba22b26f067913",
          options: Options(headers: {
            "Content-Type": "application/json",
            // "Authorization": "Bearer ${SharedPreference.localStorage.getString(SharedPrefConstraint.token)}",
          }),
        )
        .asStream()
        .map((response) {
      try {
        if (response.data != null) {
          print(response.data);
          var encodeData = json.encode(response.data);
          var jsonMap = json.decode(encodeData);

          OrderDetailsResponse orderDetailResponse =
              OrderDetailsResponse.fromJson(jsonMap);

          return orderDetailResponse;
          //  return [];
        } else {
          return null;
        }
      } catch (e) {
        print("Erorrr---------->$e");
        return null;
      }
    });
  }
}
