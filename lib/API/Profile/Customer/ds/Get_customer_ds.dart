import 'package:dio/dio.dart';
import 'dart:convert';

import 'package:treak_and_trail/Base/rest_client.dart';
import 'package:treak_and_trail/Constraints/rest_constants.dart';

import '../entity/Get_customer_response.dart';

class GetCustomerDs {
  Stream<GetCustomerResponse> customerDs({required String token}){
    String credentials =token;
    Codec<String, String> stringToBase64 = utf8.fuse(base64);
    String encoded = stringToBase64.encode(credentials);
    return RestClient()
        .dio()
        .get(
      "https://999automotive.com.au/wp-json/api/flutter_user/get_currentuserinfo?token=$encoded",
        options: Options(
            headers: {"Content-Type": "application/json", "Accept": "*/*"}),
        queryParameters: {
          "consumer_key": RestConstants.consumerKey,
          "consumer_secret": RestConstants.consumerSecret
        }
    ).asStream().map((response) {
        return GetCustomerResponse.fromJson(response.data);
    });
  }
}