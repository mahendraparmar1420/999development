class GetCustomerResponse {
  User? user;

  GetCustomerResponse({this.user});

  GetCustomerResponse.fromJson(Map<String, dynamic> json) {
    user = json['user'] != null ? User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (user != null) {
      data['user'] = user!.toJson();
    }
    return data;
  }
}

class User {
  int? id;
  String? username;
  String? nicename;
  String? email;
  String? url;
  String? registered;
  String? displayname;
  String? firstname;
  String? lastname;
  String? nickname;
  String? description;
  Capabilities? capabilities;
  List<String>? role;
  Shipping? shipping;
  Shipping? billing;
  String? avatar;
  bool? isDriverAvailable;
  String? dokanEnableSelling;

  User(
      {this.id,
        this.username,
        this.nicename,
        this.email,
        this.url,
        this.registered,
        this.displayname,
        this.firstname,
        this.lastname,
        this.nickname,
        this.description,
        this.capabilities,
        this.role,
        this.shipping,
        this.billing,
        this.avatar,
        this.isDriverAvailable,
        this.dokanEnableSelling});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    username = json['username'];
    nicename = json['nicename'];
    email = json['email'];
    url = json['url'];
    registered = json['registered'];
    displayname = json['displayname'];
    firstname = json['firstname'];
    lastname = json['lastname'];
    nickname = json['nickname'];
    description = json['description'];
    capabilities = json['capabilities'] != null
        ? Capabilities.fromJson(json['capabilities'])
        : null;
    role = json['role'].cast<String>();
    shipping = json['shipping'] != null
        ? Shipping.fromJson(json['shipping'])
        : null;
    billing =
    json['billing'] != null ? Shipping.fromJson(json['billing']) : null;
    avatar = json['avatar'];
    isDriverAvailable = json['is_driver_available'];
    dokanEnableSelling = json['dokan_enable_selling'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['username'] = username;
    data['nicename'] = nicename;
    data['email'] = email;
    data['url'] = url;
    data['registered'] = registered;
    data['displayname'] = displayname;
    data['firstname'] = firstname;
    data['lastname'] = lastname;
    data['nickname'] = nickname;
    data['description'] = description;
    if (capabilities != null) {
      data['capabilities'] = capabilities!.toJson();
    }
    data['role'] = role;
    if (shipping != null) {
      data['shipping'] = shipping!.toJson();
    }
    if (billing != null) {
      data['billing'] = billing!.toJson();
    }
    data['avatar'] = avatar;
    data['is_driver_available'] = isDriverAvailable;
    data['dokan_enable_selling'] = dokanEnableSelling;
    return data;
  }
}

class Capabilities {
  bool? customer;

  Capabilities({this.customer});

  Capabilities.fromJson(Map<String, dynamic> json) {
    customer = json['customer'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['customer'] = customer;
    return data;
  }
}

class Shipping {
  String? firstName;
  String? lastName;
  String? company;
  String? address1;
  String? address2;
  String? city;
  String? state;
  String? postcode;
  String? country;
  String? email;
  String? phone;

  Shipping(
      {this.firstName,
        this.lastName,
        this.company,
        this.address1,
        this.address2,
        this.city,
        this.state,
        this.postcode,
        this.country,
        this.email,
        this.phone});

  Shipping.fromJson(Map<String, dynamic> json) {
    firstName = json['first_name'];
    lastName = json['last_name'];
    company = json['company'];
    address1 = json['address_1'];
    address2 = json['address_2'];
    city = json['city'];
    state = json['state'];
    postcode = json['postcode'];
    country = json['country'];
    email = json['email'];
    phone = json['phone'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['company'] = company;
    data['address_1'] = address1;
    data['address_2'] = address2;
    data['city'] = city;
    data['state'] = state;
    data['postcode'] = postcode;
    data['country'] = country;
    data['email'] = email;
    data['phone'] = phone;
    return data;
  }
}
