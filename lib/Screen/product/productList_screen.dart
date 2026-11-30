// import 'package:flutter/material.dart';
// import 'package:treak_and_trail/Utils/app_utils.dart';
// import 'package:treak_and_trail/data/local/database_manager.dart';
// import '../../Constraints/route_constraint.dart';
// import '../../Constraints/string_constraint.dart';
// import '../../Utils/product_view.dart';
// import 'api/ProductListResponse.dart';
// import 'api/productlist_bloc.dart';
//
// class ProductListScreen extends StatefulWidget {
//   const ProductListScreen({Key? key}) : super(key: key);
//
//   @override
//   State<ProductListScreen> createState() => _ProductListScreenState();
// }
//
// class _ProductListScreenState extends State<ProductListScreen> {
//   List<ProductModel> productList = [];
//   List<ProductListResponse> productListData = [];
//   ProductListBloc productListBloc = ProductListBloc();
//
//
//   getAll() {
//     productListBloc.ProductListDS();
//     productListViewListener();
//   }
//
//   /// Product List Listener
//   productListViewListener() {
//     productListBloc.productListState.listen((value) async {
//       if (value.isCompleted()) {
//         setState(() {
//           productListData = value.data ?? [];
//         });
//         // if (value.data!.data!.isNotEmpty) {
//         //
//         // }
//         if (value.isError()) {
//           StringConstraint.somethingWrong.showToast(context);
//         }
//       }
//     });
//   }
//
//
//   @override
//   void initState() {
//
//     for(int i=1; i<=10; i++){
//       productList.add(ProductModel(productId: i,productDescription: "Description $i",
//       productName: "Tow Lock $i",
//         productPrice: double.parse("${i*10}"),
//         productImage: "assets/images/similarproduct.png",
//         productQuantity: 1,
//         totalQuantity: (i*1),
//       ));
//     }
//
//   }
//   @override
//   Widget build(BuildContext context) {
//     Size size = MediaQuery.of(context).size;
//     return Scaffold(
//       body: SafeArea(
//         child: Column(
//           children: [
//             /// App Bar
//             Padding(
//               padding: const EdgeInsets.all(10.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Icon(Icons.menu, size: 30),
//                   Image.asset("assets/images/999logo_m_300x.png",
//                       height: size.width * 0.07),
//                   InkWell(
//                     onTap: () {
//                       Navigator.pushNamed(context, RouteNameConstraint.searchScreen);
//
//                     },
//                     child: Padding(
//                       padding: EdgeInsets.only(right: 3),
//                       child: ImageIcon(
//                         AssetImage("assets/images/search.png"),
//                         color: Colors.black,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Expanded(
//               child: SingleChildScrollView(
//                 child: Padding(
//                   padding: EdgeInsets.symmetric(vertical: 30, horizontal: 10),
//                   child: Column(
//                     children: [
//                       ///List Of products
//                       Column(
//                         children: [
//                           GridView.builder(
//                             itemCount: productList.length,
//                             shrinkWrap: true,
//                             physics: const NeverScrollableScrollPhysics(),
//                             gridDelegate:
//                                 SliverGridDelegateWithFixedCrossAxisCount(
//                               crossAxisCount: 2,
//                               crossAxisSpacing: 18.0,
//                               mainAxisSpacing: 18.0,
//                               childAspectRatio: 15.2 / 18.6,
//                             ),
//                             itemBuilder: (BuildContext context, int subIndex) {
//                            /*   return
//                                 ProductCard(
//                                 imagePath: "assets/images/similarproduct.png",
//                                 productName: "Tow Lock and Key 50mm",
//                                 price: "79.95",
//                               );*/
//                               return ProductCard(productModel: productList[subIndex],
//                               onBuyClicked: (productModelObj) async {
//                                await DatabaseManager.addToCartProduct(ProductListResponse()).then((value) {
//                                  if(value>0){
//                                    print("Insertedddddd");
//                                  }
//                                });
//                               },
//                               );
//                             },
//                           ),
//                         ],
//                       )
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
