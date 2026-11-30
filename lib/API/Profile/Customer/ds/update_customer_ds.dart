import 'package:dio/dio.dart';
import 'package:treak_and_trail/API/Profile/Customer/entity/update_customer_request.dart';
import 'package:treak_and_trail/Base/rest_client.dart';
import 'package:treak_and_trail/Constraints/rest_constants.dart';

import '../entity/update_customer_response.dart';

class UpdateCustomerDs{
  Stream<UpdateCustomerResponse> customerUpdateDs({required String id,required UpdateProfileRequest updateCustomerRequest}){
    return RestClient()
        .dio()
        .put(
      "${RestConstants.customers}/$id",
      data: updateCustomerRequest.toJson(),
      options: Options(
       headers:
         {"Content-Type": "application/json", "Accept": "*/*"}
    ),
      queryParameters: {
        "consumer_key": RestConstants.consumerKey,
        "consumer_secret": RestConstants.consumerSecret
      }

    ).asStream().map((response) {
      return UpdateCustomerResponse.fromJson(response.data);
    });
  }
}