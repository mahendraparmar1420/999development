import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:treak_and_trail/Constraints/rest_constants.dart';
import '../../../../base/rest_client.dart';
import '../../signin/Login_Api/login_response.dart';

class GoogleLoginDs {
  Stream<UserData?> googleLoginDS(String? token) {
    const cookieLifeTime = 120960000000;
    return RestClient()
        .dio()
        .get(
      "${RestConstants.appURL}/wp-json/api/flutter_user/google_login/",
      queryParameters: {
        'second':cookieLifeTime,
        'access_token':token
      },
      options: Options(headers: {
        "Content-Type": "application/json",
        // "Authorization": "Bearer ${SharedPreference.localStorage.getString(SharedPrefConstraint.token)}",
      }),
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
          print("divya23..........${jsonMap['wp_user_id']}");

          if(jsonMap['wp_user_id']==null||jsonMap['cookie']==null||jsonMap['user']==null) {
            throw Exception(jsonMap['message']);
          }

          print("Data...........$jsonMap");

          return UserData.fromWooJson(jsonMap['user'],jsonMap['cookie']);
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

