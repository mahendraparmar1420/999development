import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:treak_and_trail/Base/rest_client.dart';
import 'package:treak_and_trail/Constraints/rest_constants.dart';
import 'package:treak_and_trail/Screen/order/Create_order/create_order_response.dart';

import 'create_order_resquest.dart';

class CreateOrderDs{
  Stream<CreateOrderResponse> createOrderDs({required CreateOrderRequest createOrderRequest}){
    var str=jsonEncode(createOrderRequest.toJson());
    var bytes=utf8.encode(str);
    var  base64str=base64.encode(bytes);

    return RestClient().dio().post(
      "${RestConstants.appURL}/wp-json/api/flutter_user/checkout",
      data: jsonEncode({
        'order':base64str
      }),
      options: Options(headers: {
      "Content-Type": "application/json",
    }),
    ).asStream().map((response) {
      // var body=jsonDecode(response.data);
      // print("Body......$body");
      if(response.statusCode==200){
        Map<String,dynamic> map={
          "code":"200",
          "urlCode":response.data
        };
        print("Response..........$map}");
        return CreateOrderResponse.fromJson(map);
      }
      else{
        return CreateOrderResponse.fromJson(response.data);
      }
    });

  }
}