class GoogleRegisterResponse {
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
  String? isSocial;
  String? phoneNumber;
  String? ggTokenId;

  GoogleRegisterResponse(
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

  GoogleRegisterResponse.fromJson(Map<String, dynamic> json) {
    print("Response Class... $json");
    id = json['id'];
    loggedIn = json['loggedIn'];
    name = json['name'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    username = json['username'];
    email = json['email'];
    picture = json['picture'];
    shipping = json['shipping'] != null
        ? Shipping.fromJson(json['shipping'])
        : null;
    billing =
    json['billing'] != null ? Shipping.fromJson(json['billing']) : null;
    isSocial = json['isSocial'];
    phoneNumber = json['phoneNumber'];
    ggTokenId = json['ggTokenId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['loggedIn'] = loggedIn;
    data['name'] = name;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['username'] = username;
    data['email'] = email;
    data['picture'] = picture;
    if (shipping != null) {
      data['shipping'] = shipping!.toJson();
    }
    if (billing != null) {
      data['billing'] = billing!.toJson();
    }
    data['isSocial'] = isSocial;
    data['phoneNumber'] = phoneNumber;
    data['ggTokenId'] = ggTokenId;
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['address_1'] = address1;
    data['city'] = city;
    data['state'] = state;
    data['postcode'] = postcode;
    data['country'] = country;
    return data;
  }
}
