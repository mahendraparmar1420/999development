/// File Name : product_detail_response.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 23-Dec-2023
/// Purpose : ProductList Response


import '../../../API/Product/entity/product_list_response.dart';

class ProductDetailResponse {
  String? code;
  String? message;
  Data? data;
  ProductDetail? productDetail;

  ProductDetailResponse({this.code, this.message, this.data,this.productDetail});

  ProductDetailResponse.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    productDetail = json['productDetail'] != null ? ProductDetail.fromJson(json['productDetail']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    if (productDetail != null) {
      data['data'] = productDetail!.toJson();
    }
    return data;
  }
}
