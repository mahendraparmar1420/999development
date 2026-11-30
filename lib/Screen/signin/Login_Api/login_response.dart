// class SignInResponse{
//   SignInData? signIn;
//   String? code;
//   String? message;
//   Data? data;
//
//   SignInResponse({this.signIn,this.code, this.message, this.data});
//
//   SignInResponse.fromJson(Map<String, dynamic> json) {
//     signIn = json['data'] != null ? SignInData.fromJson(json['data']) : null;
//     code = json['code'];
//     message = json['message'];
//     data = json['data'] != null ? new Data.fromJson(json['data']) : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this.signIn != null) {
//       data['signIn'] = this.signIn!.toJson();
//     }
//     data['code'] = this.code;
//     data['message'] = this.message;
//     if (this.data != null) {
//       data['data'] = this.data!.toJson();
//     }
//     return data;
//   }
//
// }
// class SignInData {
//   String? id;
//   bool? loggedIn;
//   String? name;
//   String? firstName;
//   String? lastName;
//   String? username;
//   String? email;
//   String? picture;
//   Shipping? shipping;
//   Shipping? billing;
//   bool? isSocial;
//   String? phoneNumber;
//   bool? ggTokenId;
//
//   SignInData(
//       {this.id,
//         this.loggedIn,
//         this.name,
//         this.firstName,
//         this.lastName,
//         this.username,
//         this.email,
//         this.picture,
//         this.shipping,
//         this.billing,
//         this.isSocial,
//         this.phoneNumber,
//         this.ggTokenId});
//
//   SignInData.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     loggedIn = json['loggedIn'];
//     name = json['name'];
//     firstName = json['first_name'];
//     lastName = json['last_name'];
//     username = json['username'];
//     email = json['email'];
//     picture = json['picture'];
//     shipping = json['shipping'] != null
//         ? new Shipping.fromJson(json['shipping'])
//         : null;
//     billing =
//     json['billing'] != null ? new Shipping.fromJson(json['billing']) : null;
//     isSocial = json['isSocial'];
//     phoneNumber = json['phoneNumber'];
//     ggTokenId = json['ggTokenId'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['loggedIn'] = this.loggedIn;
//     data['name'] = this.name;
//     data['first_name'] = this.firstName;
//     data['last_name'] = this.lastName;
//     data['username'] = this.username;
//     data['email'] = this.email;
//     data['picture'] = this.picture;
//     if (this.shipping != null) {
//       data['shipping'] = this.shipping!.toJson();
//     }
//     if (this.billing != null) {
//       data['billing'] = this.billing!.toJson();
//     }
//     data['isSocial'] = this.isSocial;
//     data['phoneNumber'] = this.phoneNumber;
//     data['ggTokenId'] = this.ggTokenId;
//     return data;
//   }
// }
//
// class Shipping {
//   String? firstName;
//   String? lastName;
//   String? address1;
//   String? city;
//   String? state;
//   String? postcode;
//   String? country;
//
//   Shipping(
//       {this.firstName,
//         this.lastName,
//         this.address1,
//         this.city,
//         this.state,
//         this.postcode,
//         this.country});
//
//   Shipping.fromJson(Map<String, dynamic> json) {
//     firstName = json['first_name'];
//     lastName = json['last_name'];
//     address1 = json['address_1'];
//     city = json['city'];
//     state = json['state'];
//     postcode = json['postcode'];
//     country = json['country'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['first_name'] = this.firstName;
//     data['last_name'] = this.lastName;
//     data['address_1'] = this.address1;
//     data['city'] = this.city;
//     data['state'] = this.state;
//     data['postcode'] = this.postcode;
//     data['country'] = this.country;
//     return data;
//   }
// }
//
// class Data {
//   int? status;
//
//   Data({this.status});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     status = json['status'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['status'] = this.status;
//     return data;
//   }
// }

import 'package:flutter/cupertino.dart';

// import '../../common/constants.dart';
// import '../../common/tools.dart';
import '../../order/orderDetails_api/orderdetail_response.dart';
// import '../serializers/user.dart';
// import 'user_address.dart';

class UserData {
  String? id;
  bool? loggedIn;
  String? name;
  String? firstName;
  String? lastName;
  String? username;
  String? email;
  String? nicename;
  String? userUrl;
  String? picture;
  String? cookie;
  String? jwtToken;
  Shipping? shipping;
  Billing? billing;
  bool isVender = false;
  bool isDeliveryBoy = false;
  bool? isSocial = false;
  bool? isDriverAvailable;
  bool isManager = false;

  /// Google Auth
  String? phoneNumber;
  String? ggTokenId;

  UserData();

  UserData.init({
    this.id,
    this.loggedIn,
    this.name,
    this.firstName,
    this.lastName,
    this.username,
    this.email,
    this.nicename,
    this.userUrl,
    this.picture,
    this.cookie,
    this.jwtToken,
    this.shipping,
    this.billing,
    this.isSocial,
    this.isDriverAvailable,
    this.phoneNumber,
    this.ggTokenId,
  });

  String get fullName =>
      name ?? [firstName ?? '', lastName ?? ''].join(' ').trim();

  String get identifierInformation =>
      (email?.isEmpty ?? true) ? username ?? '' : email ?? '';

  ///FluxListing
  String? role;

  bool get isGuest => loggedIn == null;

  UserData.fromGoogleAuth({this.phoneNumber, this.ggTokenId});

  UserData.fromWooJson(Map json, String? cookieVal, {bool? isSocial}) {
    try {
      cookie = cookieVal;
      this.isSocial = isSocial;
      id = json['id'].toString();
      name = json['displayname'];
      username = json['username'];
      phoneNumber = json['phoneNumber'];
      firstName = json['firstname'];
      lastName = json['lastname'];
      email = json['email'];
      picture = json['avatar'];
      nicename = json['nicename'];
      userUrl = json['url'];
      loggedIn = true;
      var roles = [];
      if (json['role'] is Map) {
        roles = json['role'].values.toList();
      } else {
        roles = json['role'] as List;
      }

      isVender = false;
      if (roles.isNotEmpty) {
        role = roles.first;
        if (roles.contains('seller') ||
            roles.contains('wcfm_vendor') ||
            roles.contains('administrator') ||
            roles.contains('owner')) {
          isVender = true;
        }
        if (roles.contains('wcfm_delivery_boy') || roles.contains('driver')) {
          isDeliveryBoy = true;
        }
        isManager =
            roles.contains('shop_manager') || roles.contains('administrator');
      } else {
        isVender = (json['capabilities']['wcfm_vendor'] as bool?) ?? false;
      }
      if (json['dokan_enable_selling'] != null &&
          json['dokan_enable_selling'].trim().isNotEmpty) {
        isVender = json['dokan_enable_selling'] == 'yes';
      }

      if (json['shipping'] != null) {
        shipping = Shipping.fromJson(json['shipping']);
      }
      if (json['billing'] != null) {
        billing = Billing.fromJson(json['billing']);
      }
      if (json['is_driver_available'] != null) {
        isDriverAvailable = json['is_driver_available'] == 'on' ||
            json['is_driver_available'] == true;
      }
    } catch (e) {
      print(e.toString());
    }
  }

  UserData.fromJson(Map json) {
    try {
      isSocial = json['isSocial'] ?? false;
      loggedIn = json['loggedIn'];
      id = json['id'].toString();
      cookie = json['cookie'];
      username = json['username'];
      nicename = json['nicename'];
      firstName = json['firstName'];
      lastName = json['lastName'];
      phoneNumber = json['phoneNumber'];
      name = json['displayname'] ??
          json['displayName'] ??
          '${firstName ?? ''}${(lastName?.isEmpty ?? true) ? '' : ' $lastName'}';

      email = json['email'] ?? id;
      userUrl = json['avatar'];
      picture = json['avatar'];
    } catch (e) {
      print(e.toString());
    }
  }

  // from Opencart Json
  UserData.fromOpencartJson(Map json, token) {
    try {
      loggedIn = true;
      id = (json['customer_id'] != null ? int.parse(json['customer_id']) : 0)
          .toString();
      name = json['firstname'] + ' ' + json['lastname'];
      username = '';
      cookie = token;
      firstName = json['firstname'];
      lastName = json['lastname'];
      email = json['email'];
      picture = '';
    } catch (e) {
      print(e.toString());
    }
  }

  // from Shopify json
  UserData.fromShopifyJson(Map json, token) {
    try {
      print('fromShopifyJson user $json');

      loggedIn = true;
      id = json['id'].toString();
      username = '';
      cookie = token;
      firstName = json['firstName'];
      lastName = json['lastName'];
      name = json['displayName'] ?? json['displayname'] ?? _getDisplayName;
      email = json['email'];
      picture = '';
    } catch (e) {
      print(e.toString());
    }
  }

  UserData.fromPrestaJson(Map json) {
    try {
      print('fromPresta user $json');

      loggedIn = true;
      id = json['id'].toString();
      name = json['firstname'] + ' ' + json['lastname'];
      username = json['email'];
      cookie = json['secure_key'];
      firstName = json['firstname'];
      lastName = json['lastname'];
      email = json['email'];
    } catch (e) {
      print(e.toString());
    }
  }


  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'loggedIn': loggedIn,
      'name': name,
      'firstName': firstName,
      'lastName': lastName,
      'username': username,
      'phoneNumber': phoneNumber,
      'email': email,
      'picture': picture,
      'cookie': cookie,
      'nicename': nicename,
      'url': userUrl,
      'isSocial': isSocial,
      'isVender': isVender,
      'billing': billing?.toJson(),
      'jwtToken': jwtToken,
      'role': role
    };
  }

  UserData.fromLocalJson(Map json) {
    try {
      loggedIn = json['loggedIn'];
      id = json['id'].toString();
      name = json['name'];
      cookie = json['cookie'];
      username = json['username'];
      phoneNumber = json['phoneNumber'];
      firstName = json['firstName'];
      lastName = json['lastName'];
      email = json['email'];
      picture = json['picture'];
      nicename = json['nicename'];
      userUrl = json['url'];
      isSocial = json['isSocial'];
      isVender = json['isVender'];
      jwtToken = json['jwtToken'];
      if (json['billing'] != null) {
        billing = Billing.fromJson(json['billing']);
      }
      role = json['role'];
    } catch (e) {
      print(e.toString());
    }
  }

  UserData.fromBigCommerce(Map json) {
    id = '${json['id']}';
    username = json['email'];
    email = username;

    final spaceNicename =
    json['first_name'] != null && json['last_name'] != null ? ' ' : '';
    nicename =
    '${json['first_name'] ?? ''}$spaceNicename${json['last_name'] ?? ''}';
    name = nicename;
    firstName = json['first_name'];
    lastName = json['last_name'];
  }



  UserData.fromWordpressUser(Map json, String? cookieVal) {
    try {
      cookie = cookieVal;
      id = json['id'].toString();
      name = json['displayname'];
      username = json['username'];
      firstName = json['firstname'];
      lastName = json['lastname'];
      email = json['email'];
      picture = json['avatar'];
      nicename = json['nicename'];
      userUrl = json['url'];
      loggedIn = true;
      var roles = [];
      if (json['role'] is Map) {
        roles = json['role'].values.toList();
      } else {
        roles = json['role'] as List;
      }

      if (roles.isNotEmpty) {
        role = roles.first;
      }
    } catch (e) {
      print(e.toString());
    }
  }

  String get _getDisplayName =>
      '${firstName ?? ''}${(lastName?.isEmpty ?? true) ? '' : ' $lastName'}';

  Future<String> getIdToken([bool forceRefresh = false]) => Future.value('');

  @override
  String toString() => 'User { username: $id $name $email}';
}

class UserPoints {
  int? points;
  List<UserEvent> events = [];

  UserPoints.fromJson(Map json) {
    points = json['points_balance'];

    if (json['events'] != null) {
      for (var event in json['events']) {
        events.add(UserEvent.fromJson(event));
      }
    }
  }
}

class UserEvent {
  String? id;
  String? userId;
  String? orderId;
  String? date;
  String? description;
  String? points;

  UserEvent.fromJson(Map json) {
    id = json['id'];
    userId = json['user_id'];
    orderId = json['order_id'];
    date = json['date_display_human'];
    description = json['description'];
    points = json['points'];
  }
}

