class CreateUserResponse {
  String? cookie;
  int? userId;
  String? code;
  String? message;
  ErrorData? data;

  CreateUserResponse({this.cookie, this.userId, this.code, this.message, this.data});

  CreateUserResponse.fromJson(Map<String, dynamic> json) {
    // cookie = json['cookie'];
    // userId = json['user_id'];
    if(json.containsKey('cookie')){
      cookie = json['cookie'];
    }
    if(json.containsKey('user_id')){
      userId = json['user_id'];
    }

    if(json.containsKey('code')){
      code = json['code'];
    }
    if(json.containsKey('message')){
      message = json['message'];
    }
    if(json.containsKey('data')){
      data = json['data'] != null ? ErrorData.fromJson(json['data']) : null;
    }

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    // data['cookie'] = cookie;
    // data['user_id'] = userId;

    if(data.containsKey('cookie')){
      data['cookie'] = cookie;
    }

    if(data.containsKey('user_id')){
      data['user_id'] = userId;
    }

    if(data.containsKey('code')){
      data['code'] = code;
    }
    if(data.containsKey('message')){
      data['message'] = message;
    }
    if(data.containsKey('data')){
      if (this.data != null) {
        data['data'] = this.data!.toJson();
      }
    }

    return data;
  }
}

class ErrorData {
  int? status;

  ErrorData({this.status});

  ErrorData.fromJson(Map<String, dynamic> json) {
    status = json['status'] as int?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    return data;
  }
}
