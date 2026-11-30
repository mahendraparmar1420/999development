/// File Name : brand_response.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 23-Dec-2023
/// Purpose : Brand Class

import '../../Product/entity/product_list_response.dart';

class BrandListResponse {
  String? code;
  String? message;
  Data? data;
  List<BrandsResponse>? brandList;

  BrandListResponse({this.data, this.code, this.message, this.brandList});

  BrandListResponse.fromJson(Map<String, dynamic> json) {
    if (json['brandList'] != null) {
      brandList = <BrandsResponse>[];
      json['brandList'].forEach((v) {
        brandList!.add(BrandsResponse.fromJson(v));
      });
    }
    code = json['code'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class BrandsResponse {
  String? name;
  String? image;

  BrandsResponse({this.name, this.image});

  BrandsResponse.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['image'] = image;
    return data;
  }
}
