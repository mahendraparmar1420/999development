import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:treak_and_trail/API/Order/entity/order.dart';
import 'package:treak_and_trail/API/Order/entity/order_list_response.dart';
import 'package:treak_and_trail/Constraints/get_user_data.dart';
import 'package:treak_and_trail/Constraints/rest_constants.dart';
import 'package:treak_and_trail/Screen/payment/paymentList_Api/paymentGatewayList_response.dart';
import '../../../base/rest_client.dart';

class PaymentMethodListDs {
  Stream<List<PaymentMethodListResponse>>paymentMethodListDS() {
    Map<String,dynamic> params = {
      "shipping": {
        "first_name": "John",
        "last_name": "Doe",
        "address_1": "969 Market",
        "address_2": "",
        "city": "San Francisco",
        "state": "CA",
        "postcode": "94103",
        "country": "AU"
      },
      "line_items": [
        {
          "product_id": 13172,
          "quantity": 1
        }
      ]
    };
    List<PaymentMethodListResponse> paymentMethodList=[];
    return RestClient()
        .dio()
        .post(
      "${RestConstants.appURL}/wp-json/api/flutter_woo/payment_methods",
          data: params,
          // "${RestConstants.productList}search=${search}&consumer_key=ck_24e167da8646c2202aed8d017eb1f0d2b1db4781&consumer_secret=cs_270e1ce84426819985b16ff278ba22b26f067913",
      options: Options(headers: {
        "Content-Type": "application/json",
        'User-Cookie': getCookie() ?? '',
        // "Authorization": "Bearer ${SharedPreference.localStorage.getString(SharedPrefConstraint.token)}",
      }),
    ).asStream()
        .map((response) {
      try{
        print("Response....$response");

        if (response.statusCode==200) {
          print(response.data);
          for(var item in response.data){
            paymentMethodList.add(PaymentMethodListResponse.fromJson(item));

          }

          //shippingList.add(ShippingListResponse.fromJson(response.data));
          print("paymentMethodTitle...$paymentMethodList");

          print("DecodeData--->${paymentMethodList.length}");
          return paymentMethodList;
          //  return [];
        }
        else {
          return [];
        }
      }catch(e) {
        print("Erorrr---------->$e");
        return [];
      }
    });
  }
}

