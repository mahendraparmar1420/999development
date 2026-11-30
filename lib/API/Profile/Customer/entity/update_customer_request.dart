import '../../../../Constraints/shared_prefrence_constraint.dart';
import '../../../../main.dart';

class UpdateProfileRequest {
  String? displayName;
  String? firstName;
  String? lastName;
  String? shippingAddress1;
  String? shippingAddress2;
  String? shippingCity;
  String? shippingCompany;
  String? shippingCountry;
  String? shippingState;
  String? shippingPostcode;
  String? cookie;
  bool updatePicture = false;
  String? avatar;

  UpdateProfileRequest(
      {this.displayName,
        this.firstName,
        this.lastName,
        this.shippingAddress1,
        this.shippingAddress2,
        this.shippingCity,
        this.shippingCompany,
        this.shippingCountry,
        this.shippingState,
        this.shippingPostcode,
        this.updatePicture = false,
        this.cookie,
        this.avatar});

  UpdateProfileRequest.fromJson(Map<String, dynamic> json) {
    displayName = json['display_name'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    shippingAddress1 = json['shipping_address_1'];
    shippingAddress2 = json['shipping_address_2'];
    shippingCity = json['shipping_city'];
    shippingCompany = json['shipping_company'];
    shippingCountry = json['shipping_country'];
    shippingState = json['shipping_state'];
    shippingPostcode = json['shipping_postcode'];
    cookie = json['cookie'];
    avatar = json['avatar'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['display_name'] = displayName;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['shipping_address_1'] = shippingAddress1;
    data['shipping_address_2'] = shippingAddress2;
    data['shipping_city'] = shippingCity;
    data['shipping_company'] = shippingCompany;
    data['shipping_country'] = shippingCountry;
    data['shipping_state'] = shippingState;
    data['shipping_postcode'] = shippingPostcode;
    data['cookie'] = "${SharedPref.localStorage.getString(SharedPrefConstraint.cookie)}";
    if(updatePicture == true) {
      data['avatar'] = avatar;
    }
    return data;
  }
}
