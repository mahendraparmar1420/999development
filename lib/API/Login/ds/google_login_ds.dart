import 'package:dio/dio.dart';

import '../../../Base/rest_client.dart';
import '../../../Constraints/rest_constants.dart';
import '../entity/google_login_request.dart';
import '../entity/google_login_response.dart';

class GoogleLoginDS {
  Stream<GoogleRegisterResponse> googleLoginDS(
      {required GoogleRegisterRequest googleRegisterRequest}) {
    return RestClient()
        .dio()
        .get(RestConstants.googleLogin,
            options: Options(
                headers: {"Content-Type": "application/json", "Accept": "*/*"}),
            queryParameters: googleRegisterRequest.toJson())
        .asStream()
        .map((response) {
      // if(response.data['code']==null){
      //   Map<String,dynamic> map= {
      //     "code": "200",
      //     "orderList": response.data
      //   };
      //   print("Response..........$map");
      //   return GoogleRegisterResponse.fromJson(map);
      // }
      // else{
      return GoogleRegisterResponse.fromJson(response.data);
      // }
    });
  }
}
