class GetShippingMethodRequest {
  ShippingNew? shipping;

  GetShippingMethodRequest({this.shipping});

  GetShippingMethodRequest.fromJson(Map<String, dynamic> json) {
    shipping = json['shipping'] != null
        ? new ShippingNew.fromJson(json['shipping'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.shipping != null) {
      data['shipping'] = this.shipping!.toJson();
    }
    return data;
  }
}

class ShippingNew {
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
  String? mapUrl;

  ShippingNew(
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
        this.mapUrl});

  ShippingNew.fromJson(Map<String, dynamic> json) {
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
    mapUrl = json['mapUrl'];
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
    data['mapUrl'] = this.mapUrl;
    return data;
  }
}
