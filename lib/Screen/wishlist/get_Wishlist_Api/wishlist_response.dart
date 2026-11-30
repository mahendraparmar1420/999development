class WishlistResponse {
  Map<String, dynamic> data;

  WishlistResponse({required this.data});

  factory WishlistResponse.fromJson(Map<String, dynamic> json) {;
    return WishlistResponse(
      data: json[''] != null ? new Map<String, dynamic>.from(json['']) : {},
    );
  }
}

class ProductId {
  List<String> products;

  ProductId({required this.products});

  factory ProductId.fromJson(Map<String, dynamic> json) {
    return ProductId(
      products: json['products'] != null
          ? new List<String>.from(json['products'])
          : [],
    );
  }
}
