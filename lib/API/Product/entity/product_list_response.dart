import '../../../Utils/helper.dart';
import '../../../data/local/database_manager.dart';

/// File Name : product_list_response.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 23-Dec-2023
/// Purpose : ProductList Response

class ProductDetailList {
  List<ProductDetail>? productList;
  String? code;
  String? message;
  Data? data;

  ProductDetailList({this.productList, this.code, this.message, this.data});

  ProductDetailList.fromJson(Map<String, dynamic> json) {
    if (json['productList'] != null) {
      productList = <ProductDetail>[];
      json['productList'].forEach((v) {
        productList!.add(ProductDetail.fromJson(v));
      });
    }
    code = json['code'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (productList != null) {
      data['productList'] = productList!.map((v) => v.toJson()).toList();
    }
    data['code'] = code;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class ProductDetail {
  int? id;
  String? name;
  String? slug;
  String? permalink;
  String? dateCreated;
  String? dateCreatedGmt;
  String? dateModified;
  String? dateModifiedGmt;
  String? type;
  String? status;
  String? description;
  String? shortDescription;
  String? sku;
  String? price;
  String? regularPrice;
  String? salePrice;
  List<ImageList>? images;
  int? productQuantity;
  String? productImage;
  int? stockQuantity;
  String? weight;
  String? stockStatus;
  List<Categories>? categories;
  List<int>? relatedIds;

  ProductDetail(
      {this.id,
      this.name,
      this.slug,
      this.permalink,
      this.dateCreated,
      this.dateCreatedGmt,
      this.dateModified,
      this.dateModifiedGmt,
      this.type,
      this.status,
      this.description,
      this.shortDescription,
      this.sku,
      this.price,
      this.regularPrice,
      this.salePrice,
      this.images,
      this.stockQuantity,
      this.weight,
      this.stockStatus,
      this.categories,
      this.relatedIds,
      this.productImage,
      this.productQuantity,
      });

  ProductDetail.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    slug = json['slug'];
    permalink = json['permalink'];
    dateCreated = json['date_created'];
    dateCreatedGmt = json['date_created_gmt'];
    dateModified = json['date_modified'];
    dateModifiedGmt = json['date_modified_gmt'];
    type = json['type'];
    status = json['status'];
    description = json['description'];
    shortDescription = json['short_description'];
    sku = json['sku'];
    try {
      double mainPrice = double.parse(json['price'].toString());

      // Round the double to two decimal places
      mainPrice = double.parse(mainPrice.toStringAsFixed(2));

      print(mainPrice);  // Output: xx.xx
      price = mainPrice.toString();
    }
    catch(e)
    {
      price = "00.00";
    }
    regularPrice = json['regular_price'].toString();
    salePrice = json['sale_price'].toString();
    if (json['images'] != null) {
      images = <ImageList>[];
      json['images'].forEach((v) {
        images!.add(ImageList.fromJson(v));
      });
    }
    stockQuantity = json['stock_quantity'];
    weight = json['weight'];
    stockStatus = json['stock_status'];
    if (json['categories'] != null) {
      categories = <Categories>[];
      json['categories'].forEach((v) {
        categories!.add(Categories.fromJson(v));
      });
    }
    relatedIds = json['related_ids'].cast<int>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['slug'] = slug;
    data['permalink'] = permalink;
    data['date_created'] = dateCreated;
    data['date_created_gmt'] = dateCreatedGmt;
    data['date_modified'] = dateModified;
    data['date_modified_gmt'] = dateModifiedGmt;
    data['type'] = type;
    data['status'] = status;
    data['description'] = description;
    data['short_description'] = shortDescription;
    data['sku'] = sku;
    data['price'] = price;
    data['regular_price'] = regularPrice;
    data['sale_price'] = salePrice;
    if (images != null) {
      data['images'] = images!.map((v) => v.toJson()).toList();
    }
    data['stock_quantity'] = stockQuantity;
    data['weight'] = weight;
    data['stock_status'] = stockStatus;
    if (categories != null) {
      data['categories'] = categories!.map((v) => v.toJson()).toList();
    }
    data['related_ids'] = relatedIds;
    return data;
  }

  ProductDetail.fromDBMap(Map<String, dynamic> map) {
    id = map[DatabaseManager.columCartProductId];
    name = map[DatabaseManager.columCartProductName];
    productQuantity = map[DatabaseManager.columCartProductQuantity];
    price = "${Helper.convertPrice(map[DatabaseManager.columCartProductPrice])}";
    description = map[DatabaseManager.columCartProductDescription];
    productImage = map[DatabaseManager.columCartProductImage];
    // totalQuantity = map[DatabaseManager.columCartProductTotalQuantity];
  }

}

class Dimensions {
  String? length;
  String? width;
  String? height;

  Dimensions({this.length, this.width, this.height});

  Dimensions.fromJson(Map<String, dynamic> json) {
    length = json['length'];
    width = json['width'];
    height = json['height'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['length'] = length;
    data['width'] = width;
    data['height'] = height;
    return data;
  }
}

class Categories {
  int? id;
  String? name;
  String? slug;

  Categories({this.id, this.name, this.slug});

  Categories.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    slug = json['slug'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['slug'] = slug;
    return data;
  }
}

class ImageList {
  int? id;
  String? dateCreated;
  String? dateCreatedGmt;
  String? dateModified;
  String? dateModifiedGmt;
  String? src;
  String? name;
  String? alt;

  ImageList(
      {this.id,
      this.dateCreated,
      this.dateCreatedGmt,
      this.dateModified,
      this.dateModifiedGmt,
      this.src,
      this.name,
      this.alt});

  ImageList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    dateCreated = json['date_created'];
    dateCreatedGmt = json['date_created_gmt'];
    dateModified = json['date_modified'];
    dateModifiedGmt = json['date_modified_gmt'];
    src = json['src'];
    name = json['name'];
    alt = json['alt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['date_created'] = dateCreated;
    data['date_created_gmt'] = dateCreatedGmt;
    data['date_modified'] = dateModified;
    data['date_modified_gmt'] = dateModifiedGmt;
    data['src'] = src;
    data['name'] = name;
    data['alt'] = alt;
    return data;
  }
}

class Data {
  int? status;

  Data({this.status});

  Data.fromJson(Map<String, dynamic> json) {
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    return data;
  }
}
