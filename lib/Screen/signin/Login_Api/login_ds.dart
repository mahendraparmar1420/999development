import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:treak_and_trail/Screen/order/orderDetails_api/orderdetail_response.dart';

import '../../../../Constraints/rest_constants.dart';
import '../../../../base/rest_client.dart';
import '../../signin/Login_Api/login_response.dart';

class SignInDs {
  Stream<UserData?> signInDS(String email,String password) {
    var cookieLifeTime = 120960000000;
    return RestClient()
        .dio()
        .post(
        "${RestConstants.appURL}/wp-json/api/flutter_user/generate_auth_cookie/",
        options: Options(headers: {
          "Content-Type": "application/json",
          // "Authorization": "Bearer ${SharedPreference.localStorage.getString(SharedPrefConstraint.token)}",
        }),
        queryParameters: {
          'issecure':'cool'
        },
        data: {
          'seconds': cookieLifeTime.toString(),
          'username': email,
          'password': password
        }
    ).asStream()
        .map((response) {
      try{
        if (response.data != null) {
          print(response.data);
          // var dynamicData = response.data as Map<String,dynamic>;
          // List<SignInResponse> SignIn = List<SignInResponse>.from(dynamicData.map((item) => SignInResponse.fromJson(item)));
          // SignInResponse SignIn = SignInResponse.fromJson(dynamicData);
          //SignInResponse SignIn = SignInResponse.fromJson(json.decode(dynamicData));
          //  print("DecodeData--->${dynamicData}");
          var encodeData = json.encode(response.data);
          var jsonMap = json.decode(encodeData);

          return UserData.fromJson(jsonMap);

          //  return [];
        }
        else {
          return null;
        }
      }catch(e){
        print("Erorrr---------->$e");
        return null;
      }
    });
  }
}

