import '../../../Constraints/rest_constants.dart';

/// File Name : product_list_request.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 23-Dec-2023
/// Purpose : Product List Request

class ProductListRequest {
  String? consumerKey;
  String? consumerSecret;
  String? search;
  String? order;
  int? page;
  int? perPage;
  String? category;
  String? orderby;
  String? status;
  List<int>? include;

  ProductListRequest(
      {this.consumerKey,
      this.consumerSecret,
      this.search,
      this.order,
      this.page,
      this.perPage,
      this.category,
      this.orderby,
      this.status,
      this.include});

  ProductListRequest.fromJson(Map<String, dynamic> json) {
    consumerKey = RestConstants.consumerKey;
    consumerSecret = RestConstants.consumerKey;
    search = json['search'];
    order = json['order'];
    page = json['page'];
    perPage = json['per_page'];
    if (category != null && category != "") {
      category = json['category'];
    }
    orderby = json['orderby'];
    status = json['status'];
    if (include!.isNotEmpty) {
      include = json['include[]'];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['consumer_key'] = RestConstants.consumerKey;
    data['consumer_secret'] = RestConstants.consumerSecret;
    data['search'] = search;
    data['order'] = order;
    data['page'] = page;
    data['per_page'] = perPage;
    if (category != null && category != "") {
      data['category'] = category;
    }
    data['orderby'] = orderby;
    data['status'] = status;
    if (include!.isNotEmpty) {
      data['include[]'] = include;
    }
    return data;
  }
}
