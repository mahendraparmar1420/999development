// import 'package:flutter/material.dart';
// import 'package:treak_and_trail/API/Product/entity/product_list_response.dart';
// import 'package:treak_and_trail/Constraints/image_constraint.dart';
// import 'package:treak_and_trail/Constraints/string_constraint.dart';
// import 'package:treak_and_trail/Utils/image_helper.dart';
// import 'package:treak_and_trail/model/product/product_model.dart';
// import '../Constraints/color_constraint.dart';
// import '../Constraints/font_constraint.dart';
// import '../Constraints/font_style_constraint.dart';
// import 'ButtonUI.dart';
// import 'global_text_span.dart';
//
// class ProductCard extends StatefulWidget {
//   final ProductDetail productModel;
//   const ProductCard({Key? key, required this.productModel, required this.onBuyClicked}) : super(key: key);
//   final Function(ProductDetail) onBuyClicked;
//   @override
//   State<ProductCard> createState() => _ProductCardState();
// }
//
// class _ProductCardState extends State<ProductCard> {
//   bool isInWishlist = false;
//
//   bool isProductInWishlist() {
//     return isInWishlist;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final Size size = MediaQuery.of(context).size;
//     return Container(
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(17),
//         border: Border.all(color: AppColors.borderColor),
//       ),
//       child: Stack( // Use Stack instead of Column
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     ///image
//                     AspectRatio(
//                       aspectRatio: 16 / 10,
//                       child: ((widget.productModel.images??[]).isNotEmpty)? ViewImage(url: widget.productModel.images?[0].src??"",):Image.asset(ImageConstraint.brokenImage),
//                     ),
//
//                     ///product name
//                     Text(
//                       widget.productModel.name??"",
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis,
//                       style: FontStyleConstraint.poppinsRegular12(
//                         AppColors.descriptionSub,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ],
//                 ),
//                 Column(
//                   children: [
//                     Divider(thickness: 1.2),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         GlobalTextSpan(
//                           boldtext: "\$${widget.productModel.price??""}",
//                           simpletext: StringConstraint.gstInc,
//                           boldStyle: FontStyleConstraint.montserratRegular11(
//                               AppColors.slideActiveColor,
//                               fontWeight: FontWeight.w600),
//                           simpleStyle: FontStyleConstraint.montserratRegular7(
//                               AppColors.black50,
//                               fontWeight: FontWeight.w600),
//                         ),
//
//                         ///buy  now button
//                         ButtonUI(
//                           onTap:  () {
//                             widget.onBuyClicked(widget.productModel);
//                           },
//                           padding: EdgeInsets.all(4.8),
//                           width: size.width * 0.17,
//                           borderRadius: BorderRadius.circular(5),
//                           buttonName: StringConstraint.buyNow,
//                           textStyle: FontStyleConstraint.poppinsRegular9(
//                             AppColors.whiteColor,
//                             fontWeight: FontWeight.w500,
//                           ),
//                           buttonColor: AppColors.slideActiveColor,
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           Positioned(
//             top: 0.0,
//             right: 0.0,
//             child: InkWell(
//               onTap: () {
//                 setState(() {
//                   isInWishlist = !isInWishlist;
//                 });
//               },
//               child: Card(
//                 elevation: 5,
//                 shape: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(50),
//                   borderSide: BorderSide(color: Colors.grey.shade300),
//                 ),
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: Colors.grey.shade300,
//                     shape: BoxShape.circle,
//                   ),
//                   height: 30,
//                   child: AspectRatio(
//                     aspectRatio: 1,
//                     child: Icon(
//                       isProductInWishlist()
//                           ? Icons.favorite
//                           : Icons.favorite_border,
//                       color:
//                       isProductInWishlist() ? Colors.red : Colors.grey,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
