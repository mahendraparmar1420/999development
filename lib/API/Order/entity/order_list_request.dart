/// File Name : order_list_request.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 29-Dec-2023
/// Purpose : Order List Request


import '../../../Constraints/rest_constants.dart';

class OrderListRequest {
  String? consumerKey;
  String? consumerSecret;
  int? page;
  int? perPage;
  String? search;
  String? order;
  String? orderBy;
  List<String>? status;

  OrderListRequest(
      {this.consumerKey,
        this.consumerSecret,
        this.page,
        this.perPage,
        this.search,
        this.order,
        this.orderBy,
        this.status});

  OrderListRequest.fromJson(Map<String, dynamic> json) {
    consumerKey = RestConstants.consumerKey;
    consumerSecret = RestConstants.consumerKey;
    page = json['page'];
    perPage = json['per_page'];
    search = json['search'];
    order = json['order'];
    orderBy = json['orderby'];
    if(status!.isNotEmpty) {
      status = json['status[]'];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['consumer_key'] = RestConstants.consumerKey;
    data['consumer_secret'] = RestConstants.consumerSecret;
    data['page'] = page;
    data['per_page'] = perPage;
    data['search'] = search;
    data['order'] = order;
    data['orderby'] = orderBy;
    if(status!.isNotEmpty) {
      data['status[]'] = status;
    }
    return data;
  }
}
