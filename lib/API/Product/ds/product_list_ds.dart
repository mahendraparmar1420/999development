/// File Name : product_list_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 23-Dec-2023
/// Purpose : Product List DS

import 'package:dio/dio.dart';
import 'package:treak_and_trail/API/Product/entity/product_list_request.dart';

import '../../../Base/rest_client.dart';
import '../../../Constraints/rest_constants.dart';
import '../entity/product_list_response.dart';

class ProductListDs {
  Stream<ProductDetailList> shopDs({required ProductListRequest productListRequest}) {
    return RestClient()
        .dio()
        .get(RestConstants.products,
            queryParameters: productListRequest.toJson(),
            options: Options(
                headers: {"Content-Type": "application/json", "Accept": "*/*"}),
            // queryParameters: {
            //   "consumer_key": RestConstants.consumerKey,
            //   "consumer_secret": RestConstants.consumerSecret
            // }
            )
        .asStream()
        .map((response) {
          if (response.data is List<dynamic>) {
            Map<String, dynamic> map = {
              "code": "200",
              "productList": response.data
            };
            return ProductDetailList.fromJson(map);
          } else {
            return ProductDetailList.fromJson(response.data);
          }
        });
  }
}
