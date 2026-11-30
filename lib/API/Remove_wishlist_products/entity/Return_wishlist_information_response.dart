class ReturnWishlistInformationResponse {
  MyWishlist? myWishlist;
  bool? status;
  String? message;

  ReturnWishlistInformationResponse({this.myWishlist,this.message,this.status});

  ReturnWishlistInformationResponse.fromJson(Map<String, dynamic> json) {
    myWishlist = json['My Wishlist'] != null
        ? MyWishlist.fromJson(json['My Wishlist'])
        : null;
    status = json['status'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (myWishlist != null) {
      data['My Wishlist'] = myWishlist!.toJson();
    }
    data['status'] = status;
    data['message'] = message;
    return data;
  }
}

class MyWishlist {
  List<String>? products;

  MyWishlist({this.products});

  MyWishlist.fromJson(Map<String, dynamic> json) {
    products = json['products'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['products'] = products;
    return data;
  }
}














// class ReturnWishlistInformationResponse{
//   WishlistResponse? wishlistResponse;
//   String? code;
//   String? message;
//   Data? data;
//
//   ReturnWishlistInformationResponse({this.wishlistResponse,this.code,this.message,this.data});
//
//   ReturnWishlistInformationResponse.fromJson(Map<String,dynamic> json){
//     print("Response......$json");
//     if(json['wishlistResponse'] != null){
//       wishlistResponse=<WishlistResponse>[];
//       json['wishlistResponse'].forEach((v){
//         wishlistResponse!.add(WishlistResponse.fromJson(v));
//       });
//     }
//     code=json['code'];
//     message=json['message'];
//     data=json['data']!= null?Data.fromJson(json['data']):null;
//   }
//
//   Map<String,dynamic> toJson(){
//     final Map<String,dynamic> data=<String,dynamic>{};
//     if(wishlistResponse !=null){
//       data['wishlistResponse']=wishlistResponse!.map((v) =>v.toJson()).toList();
//     }
//     data['code']=code;
//     data['message']=message;
//     if(this.data!=null){
//       data['data']=this.data!.toJson();
//     }x
//     return data;
//   }
// }
//
// class WishlistResponse {
//   MyWishlist? myWishlist;
//
//   WishlistResponse({this.myWishlist});
//
//   WishlistResponse.fromJson(Map<String, dynamic> json) {
//     myWishlist = json['My Wishlist'] != null
//         ? new MyWishlist.fromJson(json['My Wishlist'])
//         : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this.myWishlist != null) {
//       data['My Wishlist'] = this.myWishlist!.toJson();
//     }
//     return data;
//   }
// }
//
// class MyWishlist {
//   List<String>? products;
//
//   MyWishlist({this.products});
//
//   MyWishlist.fromJson(Map<String, dynamic> json) {
//     products = json['products'].cast<String>();
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['products'] = this.products;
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
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['status'] = status;
//     return data;
//   }
// }