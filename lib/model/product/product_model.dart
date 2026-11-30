import '../../data/local/database_manager.dart';

class ProductModel{
  int? productId;
  int? productQuantity;
  int? totalQuantity;
  String? productName;
  String? productDescription;
  String? productImage;
  double? productPrice;


  ProductModel({
   this.productId,
   this.productDescription,
   this.productName,
   this.productPrice,
   this.productQuantity,
   this.productImage,
   this.totalQuantity,
  });

  ProductModel.fromDBMap(Map<String, dynamic> map) {
    productId = map[DatabaseManager.columCartProductId];
    productName = map[DatabaseManager.columCartProductName];
    productImage = map[DatabaseManager.columCartProductImage];
    productQuantity = map[DatabaseManager.columCartProductQuantity];
    productPrice = map[DatabaseManager.columCartProductPrice];
    productDescription = map[DatabaseManager.columCartProductDescription];
    totalQuantity = map[DatabaseManager.columCartProductTotalQuantity];
  }

  Map<String, dynamic> toDBMap() {
    return {
      DatabaseManager.columCartProductId: productId,
      DatabaseManager.columCartProductName :productName,
      DatabaseManager.columCartProductPrice :productPrice,
      DatabaseManager.columCartProductQuantity :productQuantity,
      DatabaseManager.columCartProductDescription :productDescription,
      DatabaseManager.columCartProductImage :productImage,
      DatabaseManager.columCartProductTotalQuantity :totalQuantity,
    };
  }

}