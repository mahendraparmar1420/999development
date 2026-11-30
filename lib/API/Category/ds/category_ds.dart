/// File Name : brand_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 23-Dec-2023
/// Purpose : Category DS

import 'package:dio/dio.dart';

import '../../../Base/rest_client.dart';
import '../../../Constraints/rest_constants.dart';
import '../entity/category_response.dart';

class CategoryDS {
  Stream<CategoryListResponse> categoryDs() {
    return RestClient()
        .dio()
        .get(RestConstants.category,
            options: Options(
                headers: {"Content-Type": "application/json", "Accept": "*/*"}),
            queryParameters: {
              "consumer_key": RestConstants.consumerKey,
              "consumer_secret": RestConstants.consumerSecret,
              "hide_empty" : true,
            })
        .asStream()
        .map((response) {
          if (response.data is List<dynamic>) {
            Map<String, dynamic> map = {
              "code": "200",
              "categoryList": response.data
            };
            return CategoryListResponse.fromJson(map);
          } else {
            return CategoryListResponse.fromJson(response.data);
          }
        });
  }
}
