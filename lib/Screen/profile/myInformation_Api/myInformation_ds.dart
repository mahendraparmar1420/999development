

import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:treak_and_trail/Screen/profile/updateProfile_Api/updateProfile_response.dart';

import '../../../../Constraints/rest_constants.dart';
import '../../../../base/rest_client.dart';

class MyInformationDs {
  Stream<UpdateProfileResponse?> myInformationDS() {
    return RestClient()
        .dio()
        .put(
      "${RestConstants.myInformation}23?consumer_key=ck_24e167da8646c2202aed8d017eb1f0d2b1db4781&consumer_secret=cs_270e1ce84426819985b16ff278ba22b26f067913",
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
          // List<UpdateProfilelResponse> UpdateProfilel = List<UpdateProfilelResponse>.from(dynamicData.map((item) => UpdateProfilelResponse.fromJson(item)));
          // UpdateProfilelResponse UpdateProfilel = UpdateProfilelResponse.fromJson(dynamicData);
          //UpdateProfilelResponse UpdateProfilel = UpdateProfilelResponse.fromJson(json.decode(dynamicData));
          //  print("DecodeData--->${dynamicData}");
          var encodeData = json.encode(response.data);
          var jsonMap = json.decode(encodeData);

          UpdateProfileResponse updateProfileResponse = UpdateProfileResponse.fromJson(jsonMap);

          return updateProfileResponse;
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

