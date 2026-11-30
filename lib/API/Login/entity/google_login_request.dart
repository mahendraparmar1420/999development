import '../../../Constraints/rest_constants.dart';

class GoogleRegisterRequest {
  String? email;
  String? name;
  String? consumerKey;
  String? consumerSecret;

  GoogleRegisterRequest(
      {this.email, this.name, this.consumerKey, this.consumerSecret});

  GoogleRegisterRequest.fromJson(Map<String, dynamic> json) {
    email = json['email'];
    name = json['name'];
    consumerKey = RestConstants.consumerKey;
    consumerSecret = RestConstants.consumerKey;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['email'] = email;
    data['name'] = name;
    data['consumer_key'] = RestConstants.consumerKey;
    data['consumer_secret'] = RestConstants.consumerSecret;
    return data;
  }
}
