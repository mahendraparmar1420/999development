import '../../Product/entity/product_list_response.dart';
import '../../Profile/Customer/entity/Get_customer_response.dart';

class GetShippingMethodResponse {
  List<ShippingMethod>? shippingList;
  String? code;
  String? message;
  Data? data;


  GetShippingMethodResponse(
      { this.shippingList, this.code, this.message, this.data});

  GetShippingMethodResponse.fromJson(Map<String, dynamic> json) {
    if (json['shippingList'] != null) {
      shippingList = <ShippingMethod>[];
      json['shippingList'].forEach((v) {
        shippingList!.add(ShippingMethod.fromJson(v));
      });
    }
    code = json['code'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (shippingList != null) {
      data['shippingList'] = shippingList!.map((v) => v.toJson()).toList();
    }
    data['code'] = code;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

// class ShippingMethod {
//   String? id;
//   String? title;
//   String? description;
//   Links? lLinks;
//
//   ShippingMethod({this.id, this.title, this.description, this.lLinks});
//
//   ShippingMethod.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     title = json['title'];
//     description = json['description'];
//     lLinks = json['_links'] != null ? new Links.fromJson(json['_links']) : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['title'] = this.title;
//     data['description'] = this.description;
//     if (this.lLinks != null) {
//       data['_links'] = this.lLinks!.toJson();
//     }
//     return data;
//   }
// }

class ShippingMethod {
  String? id;
  String? methodId;
  int? instanceId;
  String? label;
  String? cost;
  List<Null>? taxes;
  int? shippingTax;

  ShippingMethod(
      {this.id,
        this.methodId,
        this.instanceId,
        this.label,
        this.cost,
        this.taxes,
        this.shippingTax});

  ShippingMethod.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    methodId = json['method_id'];
    instanceId = json['instance_id'];
    label = json['label'];
    cost = json['cost'];
    // if (json['taxes'] != null) {
    //   taxes = <Null>[];
    //   json['taxes'].forEach((v) {
    //     taxes!.add(new Null.fromJson(v));
    //   });
    // }
    shippingTax = json['shipping_tax'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['method_id'] = this.methodId;
    data['instance_id'] = this.instanceId;
    data['label'] = this.label;
    data['cost'] = this.cost;
    // if (this.taxes != null) {
    //   data['taxes'] = this.taxes!.map((v) => v.toJson()).toList();
    // }
    data['shipping_tax'] = this.shippingTax;
    return data;
  }
}

class Links {
  List<Self>? self;
  // List<Collection>? collection;

  Links({this.self,
    // this.collection
  });

  Links.fromJson(Map<String, dynamic> json) {
    if (json['self'] != null) {
      self = <Self>[];
      json['self'].forEach((v) {
        self!.add(new Self.fromJson(v));
      });
    }
    // if (json['collection'] != null) {
    //   collection = <Collection>[];
    //   json['collection'].forEach((v) {
    //     collection!.add(new Collection.fromJson(v));
    //   });
    // }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.self != null) {
      data['self'] = this.self!.map((v) => v.toJson()).toList();
    }
    // if (this.collection != null) {
    //   data['collection'] = this.collection!.map((v) => v.toJson()).toList();
    // }
    return data;
  }
}

class Self {
  String? href;

  Self({this.href});

  Self.fromJson(Map<String, dynamic> json) {
    href = json['href'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['href'] = this.href;
    return data;
  }
}

// class GetShippingMethodResponse {
//   String? id;
//   String? methodId;
//   int? instanceId;
//   String? label;
//   String? cost;
//   List<Null>? taxes;
//   int? shippingTax;
//
//   GetShippingMethodResponse(
//       {this.id,
//         this.methodId,
//         this.instanceId,
//         this.label,
//         this.cost,
//         this.taxes,
//         this.shippingTax});
//
//   GetShippingMethodResponse.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     methodId = json['method_id'];
//     instanceId = json['instance_id'];
//     label = json['label'];
//     cost = json['cost'];
//     // if (json['taxes'] != null) {
//     //   taxes = <Null>[];
//     //   json['taxes'].forEach((v) {
//     //     taxes!.add(new Null.fromJson(v));
//     //   });
//     // }
//     shippingTax = json['shipping_tax'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['method_id'] = this.methodId;
//     data['instance_id'] = this.instanceId;
//     data['label'] = this.label;
//     data['cost'] = this.cost;
//     // if (this.taxes != null) {
//     //   data['taxes'] = this.taxes!.map((v) => v.toJson()).toList();
//     // }
//     data['shipping_tax'] = this.shippingTax;
//     return data;
//   }
// }