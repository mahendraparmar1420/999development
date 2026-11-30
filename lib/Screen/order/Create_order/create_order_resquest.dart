import 'package:treak_and_trail/API/Login/entity/google_login_response.dart';

class CreateOrderRequest {
  bool? setPaid;
  List<LineItems>? lineItems;
  String? customerId;
  String? currency;
  String? paymentMethod;
  String? paymentMethodTitle;
  String? status;
  OrderBilling? billing;
  OrderShipping? shipping;
  List<ShippingLines>? shippingLines;
  String? token;

  CreateOrderRequest(
      {this.setPaid,
        this.lineItems,
        this.customerId,
        this.currency,
        this.paymentMethod,
        this.paymentMethodTitle,
        this.status,
        this.billing,
        this.shipping,
        this.shippingLines,
        this.token});

  CreateOrderRequest.fromJson(Map<String, dynamic> json) {
    setPaid = json['set_paid'];
    if (json['line_items'] != null) {
      lineItems = <LineItems>[];
      json['line_items'].forEach((v) {
        lineItems!.add(new LineItems.fromJson(v));
      });
    }
    customerId = json['customer_id'];
    currency = json['currency'];
    paymentMethod = json['payment_method'];
    paymentMethodTitle = json['payment_method_title'];
    status = json['status'];
    billing =
    json['billing'] != null ? new OrderBilling.fromJson(json['billing']) : null;
    shipping = json['shipping'] != null
        ? new OrderShipping.fromJson(json['shipping'])
        : null;
    if (json['shipping_lines'] != null) {
      shippingLines = <ShippingLines>[];
      json['shipping_lines'].forEach((v) {
        shippingLines!.add(new ShippingLines.fromJson(v));
      });
    }
    if(json['shipping_lines'] == null)
      {
        shippingLines = <ShippingLines>[];
      }
    token = json['token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['set_paid'] = this.setPaid;
    if (this.lineItems != null) {
      data['line_items'] = this.lineItems!.map((v) => v.toJson()).toList();
    }
    data['customer_id'] = this.customerId;
    data['currency'] = this.currency;
    data['payment_method'] = this.paymentMethod;
    data['payment_method_title'] = this.paymentMethodTitle;
    data['status'] = this.status;
    if (this.billing != null) {
      data['billing'] = this.billing!.toJson();
    }
    if (this.shipping != null) {
      data['shipping'] = this.shipping!.toJson();
    }
    if (this.shippingLines != null) {
      data['shipping_lines'] =
          this.shippingLines!.map((v) => v.toJson()).toList();
    }
    data['token'] = this.token;
    return data;
  }
}

class LineItems {
  int? productId;
  int? quantity;
  double? subtotal;
  double? total;
  int? variationId;
  List<Null>? metaData;

  LineItems(
      {this.productId,
        this.quantity,
        this.subtotal,
        this.total,
        this.variationId,
        this.metaData});

  LineItems.fromJson(Map<String, dynamic> json) {
    productId = json['product_id'];
    quantity = json['quantity'];
    subtotal = json['subtotal'];
    total = json['total'];
    variationId = json['variation_id'];
    // if (json['meta_data'] != null) {
    //   metaData = <Null>[];
    //   json['meta_data'].forEach((v) {
    //     metaData!.add(Null.fromJson(v));
    //   });
    // }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['product_id'] = this.productId;
    data['quantity'] = this.quantity;
    data['subtotal'] = this.subtotal;
    data['total'] = this.total;
    data['variation_id'] = this.variationId;
    // if (this.metaData != null) {
    //   data['meta_data'] = this.metaData!.map((v) => v.toJson()).toList();
    // }
    return data;
  }
}

class OrderBilling {
  String? firstName;
  String? lastName;
  String? address1;
  String? address2;
  String? company;
  String? city;
  String? state;
  String? country;
  String? phone;
  String? postcode;
  String? email;

  OrderBilling(
      {this.firstName,
        this.lastName,
        this.address1,
        this.address2,
        this.company,
        this.city,
        this.state,
        this.country,
        this.phone,
        this.postcode,
        this.email});

  OrderBilling.fromJson(Map<String, dynamic> json) {
    firstName = json['first_name'];
    lastName = json['last_name'];
    address1 = json['address_1'];
    address2 = json['address_2'];
    company = json['company'];
    city = json['city'];
    state = json['state'];
    country = json['country'];
    phone = json['phone'];
    postcode = json['postcode'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['first_name'] = this.firstName;
    data['last_name'] = this.lastName;
    data['address_1'] = this.address1;
    data['address_2'] = this.address2;
    data['company'] = this.company;
    data['city'] = this.city;
    data['state'] = this.state;
    data['country'] = this.country;
    data['phone'] = this.phone;
    data['postcode'] = this.postcode;
    data['email'] = this.email;
    return data;
  }
}
class OrderShipping {
  String? firstName;
  String? lastName;
  String? address1;
  String? address2;
  String? company;
  String? city;
  String? state;
  String? country;
  String? phone;
  String? postcode;
  String? email;

  OrderShipping(
      {this.firstName,
        this.lastName,
        this.address1,
        this.address2,
        this.company,
        this.city,
        this.state,
        this.country,
        this.phone,
        this.postcode,
        this.email});

  OrderShipping.fromJson(Map<String, dynamic> json) {
    firstName = json['first_name'];
    lastName = json['last_name'];
    address1 = json['address_1'];
    address2 = json['address_2'];
    company = json['company'];
    city = json['city'];
    state = json['state'];
    country = json['country'];
    phone = json['phone'];
    postcode = json['postcode'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['first_name'] = this.firstName;
    data['last_name'] = this.lastName;
    data['address_1'] = this.address1;
    data['address_2'] = this.address2;
    data['company'] = this.company;
    data['city'] = this.city;
    data['state'] = this.state;
    data['country'] = this.country;
    data['phone'] = this.phone;
    data['postcode'] = this.postcode;
    data['email'] = this.email;
    return data;
  }
}

class ShippingLines {
  String? methodId;
  int? flexibleShippingSingle;
  String? methodTitle;
  double? total;

  ShippingLines(
      {this.methodId,
        this.flexibleShippingSingle,
        this.methodTitle,
        this.total});

  ShippingLines.fromJson(Map<String, dynamic> json) {
    methodId = json['method_id'];
    flexibleShippingSingle = json['flexible_shipping_single'];
    methodTitle = json['method_title'];
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['method_id'] = this.methodId;
    data['flexible_shipping_single'] = this.flexibleShippingSingle;
    data['method_title'] = this.methodTitle;
    data['total'] = this.total;
    return data;
  }
}
