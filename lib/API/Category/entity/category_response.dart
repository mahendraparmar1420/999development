import '../../Product/entity/product_list_response.dart';

/// File Name : brand_response.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 23-Dec-2023
/// Purpose : Category response Class


class CategoryListResponse {
  List<Category>? categoryList;
  String? code;
  String? message;
  Data? data;

  CategoryListResponse({this.categoryList, this.code, this.message, this.data});

  CategoryListResponse.fromJson(Map<String, dynamic> json) {
    if (json['categoryList'] != null) {
      categoryList = <Category>[];
      json['categoryList'].forEach((v) {
        categoryList!.add(Category.fromJson(v));
      });
    }
    code = json['code'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (categoryList != null) {
      data['categoryList'] = categoryList!.map((v) => v.toJson()).toList();
    }
    data['code'] = code;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Category {
  int? id;
  String? name;
  String? slug;
  String? display;
  CategoryImage? image;
  int? menuOrder;
  int? count;

  Category(
      {this.id,
        this.name,
        this.slug,
        this.display,
        this.image,
        this.menuOrder,
        this.count});

  Category.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    slug = json['slug'];
    display = json['display'];
    image = json['image'] != null ? CategoryImage.fromJson(json['image']) : null;
    menuOrder = json['menu_order'];
    count = json['count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['slug'] = slug;
    data['display'] = display;
    if (image != null) {
      data['image'] = image!.toJson();
    }
    data['menu_order'] = menuOrder;
    data['count'] = count;
    return data;
  }
}

class CategoryImage {
  int? id;
  String? src;

  CategoryImage({this.id, this.src});

  CategoryImage.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    src = json['src'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['src'] = src;
    return data;
  }
}
