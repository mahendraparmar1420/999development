class RemoveWishlistProductResponse{
  List<RemoveSuccessResponse>? successResponse;
  String? code;
  String? message;
  Data? data;

  RemoveWishlistProductResponse({this.successResponse,this.code,this.message,this.data});

  RemoveWishlistProductResponse.fromJson(Map<String,dynamic> json){
    if(json['successResponse']!= null){
      successResponse=<RemoveSuccessResponse>[];
      json['successResponse'].forEach((v){
        successResponse!.add(RemoveSuccessResponse.fromJson(v));
      });
    }
    code = json['code'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String,dynamic> toJson(){
    final Map<String,dynamic> data=<String,dynamic>{};
    if(successResponse!=null){
      data['successResponse']=successResponse!.map((v) => v.toJson()).toList();
    }
    data['code']=code;
    data['message']=message;
    if(this.data !=null){
      data['data']=this.data!.toJson();
    }
    return data;
  }
}
class RemoveSuccessResponse {
  bool? status;
  String? message;

  RemoveSuccessResponse({this.status, this.message});

  RemoveSuccessResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    return data;
  }
}


class Data {
  int? status;

  Data({this.status});

  Data.fromJson(Map<String, dynamic> json) {
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    return data;
  }
}
