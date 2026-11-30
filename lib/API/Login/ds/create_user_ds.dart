/// File Name : product_list_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 23-Dec-2023
/// Purpose : Product List DS

import 'package:dio/dio.dart';
import 'package:treak_and_trail/API/Login/entity/create_user_response.dart';
import 'package:treak_and_trail/API/Product/entity/product_list_request.dart';

import '../../../Base/rest_client.dart';
import '../../../Constraints/rest_constants.dart';
import '../entity/create_user_request.dart';

class CreateUserDs {
  Stream<CreateUserResponse>? createUserDs({required CreateUserRequest createUserRequest}) {
    try{
      return RestClient()
          .dio()
          .post(
        "https://999automotive.com.au/wp-json/api/flutter_user/sign_up/?insecure=cool",
        data: createUserRequest.toJson(),
        options: Options(
            headers: {"Content-Type": "application/json", "Accept": "*/*"}),
      )
          .asStream()
          .map((response) {
        if (response.data is List<dynamic>) {
          // Map<String, dynamic> map = {"code": "200", "CreateUser": response.data};
          return CreateUserResponse.fromJson(response.data);
        } else {
          return CreateUserResponse.fromJson(response.data);
        }
      });
    }catch(e){
      return null;
    }

  }
}
