/// File Name : product_detail_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 23-Dec-2023
/// Purpose : Product List DS

import 'package:dio/dio.dart';

import '../../../Base/rest_client.dart';
import '../../../Constraints/rest_constants.dart';
import '../entity/product_detail_response.dart';

class ProductDetailDS {
  Stream<ProductDetailResponse> shopDs({required String id}) {
    return RestClient()
        .dio()
        .get("${RestConstants.products}/$id",
            options: Options(
                headers: {"Content-Type": "application/json", "Accept": "*/*"}),
            queryParameters: {
              "consumer_key": RestConstants.consumerKey,
              "consumer_secret": RestConstants.consumerSecret
            })
        .asStream()
        .map((response) {

          print("TYPE =====>>>>>> ${response.data.runtimeType}");

          if (response.data['code'] == null) {
            Map<String, dynamic> map = {
              "code": "200",
              "productDetail": response.data
            };
            return ProductDetailResponse.fromJson(map);
          } else {
            return ProductDetailResponse.fromJson(response.data);
          }
        });
  }
}
