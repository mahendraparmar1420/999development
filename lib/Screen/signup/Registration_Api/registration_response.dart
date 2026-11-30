class SignUpResponse {
  String? id;
  bool? loggedIn;
  String? name;
  String? firstName;
  String? lastName;
  String? username;
  String? email;
  String? picture;
  Shipping? shipping;
  Shipping? billing;
  bool? isSocial;
  String? phoneNumber;
  bool? ggTokenId;

  SignUpResponse(
      {this.id,
        this.loggedIn,
        this.name,
        this.firstName,
        this.lastName,
        this.username,
        this.email,
        this.picture,
        this.shipping,
        this.billing,
        this.isSocial,
        this.phoneNumber,
        this.ggTokenId});

  SignUpResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    loggedIn = json['loggedIn'];
    name = json['name'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    username = json['username'];
    email = json['email'];
    picture = json['picture'];
    shipping = json['shipping'] != null
        ? new Shipping.fromJson(json['shipping'])
        : null;
    billing =
    json['billing'] != null ? new Shipping.fromJson(json['billing']) : null;
    isSocial = json['isSocial'];
    phoneNumber = json['phoneNumber'];
    ggTokenId = json['ggTokenId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['loggedIn'] = this.loggedIn;
    data['name'] = this.name;
    data['first_name'] = this.firstName;
    data['last_name'] = this.lastName;
    data['username'] = this.username;
    data['email'] = this.email;
    data['picture'] = this.picture;
    if (this.shipping != null) {
      data['shipping'] = this.shipping!.toJson();
    }
    if (this.billing != null) {
      data['billing'] = this.billing!.toJson();
    }
    data['isSocial'] = this.isSocial;
    data['phoneNumber'] = this.phoneNumber;
    data['ggTokenId'] = this.ggTokenId;
    return data;
  }
}

class Shipping {
  String? firstName;
  String? lastName;
  String? address1;
  String? city;
  String? state;
  String? postcode;
  String? country;

  Shipping(
      {this.firstName,
        this.lastName,
        this.address1,
        this.city,
        this.state,
        this.postcode,
        this.country});

  Shipping.fromJson(Map<String, dynamic> json) {
    firstName = json['first_name'];
    lastName = json['last_name'];
    address1 = json['address_1'];
    city = json['city'];
    state = json['state'];
    postcode = json['postcode'];
    country = json['country'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['first_name'] = this.firstName;
    data['last_name'] = this.lastName;
    data['address_1'] = this.address1;
    data['city'] = this.city;
    data['state'] = this.state;
    data['postcode'] = this.postcode;
    data['country'] = this.country;
    return data;
  }
}
