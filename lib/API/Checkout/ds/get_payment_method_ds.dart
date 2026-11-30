import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:treak_and_trail/Base/rest_client.dart';
import 'package:treak_and_trail/Constraints/rest_constants.dart';

import '../../../Constraints/shared_prefrence_constraint.dart';
import '../../../main.dart';
import '../entity/get_payment_method_response.dart';

class GetPaymentMethodDs {
  String encodedString = base64Encode(utf8
      .encode(SharedPref.localStorage.getString(SharedPrefConstraint.cookie)!));
  Stream<List<PaymentMethodNew>> paymentDs() {
    return RestClient()
        .dio()
        .post(
            // RestConstants.paymentGateways,
            "https://999automotive.com.au/wp-json/api/flutter_woo/payment_methods",
            options: Options(
              headers: {
                "Content-Type": "application/json",
                "Accept": "*/*",
                // 'User-Cookie': encodedString ?? '',
              },
            ),
            queryParameters: {
              "consumer_key": RestConstants.consumerKey,
              "consumer_secret": RestConstants.consumerSecret,
            })
        .asStream()
        .map((response) {
           try{

             List<PaymentMethodNew> data = (response.data as List<dynamic>).map((data) {
               return PaymentMethodNew.fromJson(data);
             }).toList();

             return data;
           }catch(e){
             print("PaymentMethodError---->${e.toString()}");
             return [];
           }

        });
  }
}
