

import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:treak_and_trail/API/Profile/Customer/entity/update_customer_request.dart';
import 'package:treak_and_trail/Screen/profile/updateProfile_Api/updateProfile_response.dart';

import '../../../../Constraints/rest_constants.dart';
import '../../../../base/rest_client.dart';
import '../../../API/Profile/Customer/entity/update_customer_response.dart';

class UpdateProfileDs {
  Stream<UpdateCustomerResponse> updateProfileDS({required UpdateProfileRequest updateProfileRequest}) {
    return RestClient()
        .dio()
        .post(
      "${RestConstants.appURL}/${RestConstants.updateProfile}",
      data: updateProfileRequest.toJson(),
      options: Options(headers: {
        "Content-Type": "application/json",
        // "Authorization": "Bearer ${SharedPreference.localStorage.getString(SharedPrefConstraint.token)}",
      }),
    ).asStream()
        .map((response) {
          return UpdateCustomerResponse.fromJson(response.data);
      // try{
      //   if (response.data != null) {
      //     print(response.data);
      //     var encodeData = json.encode(response.data);
      //     var jsonMap = json.decode(encodeData);
      //
      //     UpdateProfileResponse updateProfileResponse = UpdateProfileResponse.fromJson(jsonMap);
      //
      //     return updateProfileResponse;
      //     //  return [];
      //   }
      //   else {
      //     return null;
      //   }
      // }catch(e){
      //   print("Erorrr---------->$e");
      //   return null;
      // }
    });
  }
}

