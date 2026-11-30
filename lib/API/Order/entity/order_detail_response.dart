import '../../Product/entity/product_list_response.dart';
import 'order_list_response.dart';

class OrderDetailResponse {
  String? code;
  String? message;
  Data? data;
  OrderList? orderList;

  OrderDetailResponse({this.code, this.message, this.data,this.orderList});

  OrderDetailResponse.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    orderList = json['orderList'] != null ? OrderList.fromJson(json['orderList']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    if (orderList != null) {
      data['data'] = orderList!.toJson();
    }
    return data;
  }
}
