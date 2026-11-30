/// File Name : brand_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 23-Dec-2023
/// Purpose : Brand DS

import 'package:dio/dio.dart';

import '../../../Base/rest_client.dart';
import '../../../Constraints/rest_constants.dart';
import '../entity/brand_response.dart';

class BrandDS {
  Stream<BrandListResponse> categoryDs() {
    return RestClient()
        .dio()
        .get(RestConstants.brands,
            options: Options(
                headers: {"Content-Type": "application/json", "Accept": "*/*"}),
            queryParameters: {
              "consumer_key": RestConstants.consumerKey,
              "consumer_secret": RestConstants.consumerSecret
            })
        .asStream()
        .map((response) {
          if (response.data is List<dynamic>) {
            Map<String, dynamic> map = {
              "code": "200",
              "brandList": response.data
            };
            return BrandListResponse.fromJson(map);
          } else {
            return BrandListResponse.fromJson(response.data);
          }
        });
  }
}
