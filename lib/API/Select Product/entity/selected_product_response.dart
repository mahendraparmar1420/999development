import '../../../Utils/helper.dart';
import '../../../data/local/database_manager.dart';

class SlectedProductResponse {
  int? iD;
  String? title;
  String? content;
  String? date;
  String? author;
  String? price;
  String? image;
  String? description;
  int? productQuantity;


  SlectedProductResponse(
      {this.iD,
        this.title,
        this.content,
        this.date,
        this.author,
        this.price,
        this.image});

  SlectedProductResponse.fromJson(Map<String, dynamic> json) {
    iD = json['ID'];
    title = json['title'];
    content = json['content'];
    date = json['date'];
    author = json['author'];
    price = json['price'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['ID'] = this.iD;
    data['title'] = this.title;
    data['content'] = this.content;
    data['date'] = this.date;
    data['author'] = this.author;
    data['price'] = this.price;
    data['image'] = this.image;
    return data;
  }

  SlectedProductResponse.fromDBMap(Map<String, dynamic> map) {
    iD = map[DatabaseManager.columCartProductId];
    title = map[DatabaseManager.columCartProductName];
    productQuantity = map[DatabaseManager.columCartProductQuantity];
    price = "${Helper.convertPrice(map[DatabaseManager.columCartProductPrice])}";
    description = map[DatabaseManager.columCartProductDescription];
    image = map[DatabaseManager.columCartProductImage];
    // totalQuantity = map[DatabaseManager.columCartProductTotalQuantity];
  }


}
