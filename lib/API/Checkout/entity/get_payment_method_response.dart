import '../../Product/entity/product_list_response.dart';

class GetPaymentMethodResponse{
  List<PaymentMethod>? paymentList;
  String? code;
  String? message;
  Data? data;

  GetPaymentMethodResponse(
      { this.paymentList, this.code, this.message, this.data});

  GetPaymentMethodResponse.fromJson(Map<String, dynamic> json) {
    if (json['paymentList'] != null) {
      paymentList = <PaymentMethod>[];
      json['paymentList'].forEach((v) {
        paymentList!.add(PaymentMethod.fromJson(v));
      });
    }
    code = json['code'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (paymentList != null) {
      data['paymentList'] = paymentList!.map((v) => v.toJson()).toList();
    }
    data['code'] = code;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }

}
class PaymentMethod {
  String? id;
  String? title;
  String? description;
  String? order;
  bool? enabled;
  String? methodTitle;
  String? methodDescription;
  List<String>? methodSupports;

  PaymentMethod(
      {this.id,
        this.title,
        this.description,
        this.order,
        this.enabled,
        this.methodTitle,
        this.methodDescription,
        this.methodSupports});

  PaymentMethod.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    order = json['order'].toString();
    enabled = json['enabled'];
    methodTitle = json['method_title'];
    methodDescription = json['method_description'];
    methodSupports = json['method_supports'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['description'] = this.description;
    data['order'] = this.order;
    data['enabled'] = this.enabled;
    data['method_title'] = this.methodTitle;
    data['method_description'] = this.methodDescription;
    data['method_supports'] = this.methodSupports;
    return data;
  }
}


class PaymentMethodNew {
  String id;
  String title;
  String methodTitle;
  String description;

  PaymentMethodNew({
    required this.id,
    required this.title,
    required this.methodTitle,
    required this.description,
  });

  factory PaymentMethodNew.fromJson(Map<String, dynamic> json) {
    return PaymentMethodNew(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      methodTitle: json['method_title'] ?? '',
      description: json['description'] ?? '',
    );
  }
}
