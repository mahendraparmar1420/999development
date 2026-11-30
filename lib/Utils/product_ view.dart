import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:treak_and_trail/API/Product/entity/product_list_response.dart';
import 'package:treak_and_trail/Constraints/componet_constraint.dart';
import 'package:treak_and_trail/Constraints/get_user_data.dart';
import 'package:treak_and_trail/Constraints/image_constraint.dart';
import 'package:treak_and_trail/Constraints/string_constraint.dart';
import 'package:treak_and_trail/Utils/app_utils.dart';
import 'package:treak_and_trail/Utils/image_helper.dart';
import 'package:treak_and_trail/data/local/database_manager.dart';
import 'package:treak_and_trail/model/product/product_model.dart';
import '../Constraints/color_constraint.dart';
import '../Constraints/font_constraint.dart';
import '../Constraints/font_style_constraint.dart';
import '../Screen/NotifyListener/controller.dart';
import 'ButtonUI.dart';
import 'global_text_span.dart';

class ProductCard extends StatefulWidget {
  const ProductCard({super.key,
    this.sizeButton,
    required this.productImage,
    required this.productTitle,
    required this.productPrice,
    required this.productDetail,
    this.padding,
    this.margin,
    this.buttonOnTap,
    this.productOnTap,

  });
  final double? sizeButton;
  final String productImage;
  final String productTitle;
  final String productPrice;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final GestureTapCallback? buttonOnTap;
  final GestureTapCallback? productOnTap;
  final ProductDetail productDetail;


  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  @override
  Widget build(BuildContext context) {
    List<ProductDetail> wish = Provider.of<WishListProduct>(context).wishList1;
    final Size size = MediaQuery.of(context).size;
    for (int i = 0; i < GlobalList.wishlist.length; i++) {
      if (wish[i].id == GlobalList.wishlist[i].id) {
        setState(() {});
      }
    }
    return
      Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Stack( // Use Stack instead of Column
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              //mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ///image
                    AspectRatio(
                      aspectRatio: 16/9,
                      child: ViewImage(url: widget.productImage,),
                    ),

                    ///product name
                    Text(
                     widget.productTitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: FontStyleConstraint.poppinsRegular12(
                        AppColors.descriptionSub,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Divider(thickness: 1.2),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GlobalTextSpan(
                          boldtext: widget.productPrice,
                          simpletext: StringConstraint.gstInc,
                          boldStyle: FontStyleConstraint.montserratRegular11(
                              AppColors.slideActiveColor,
                              fontWeight: FontWeight.w600),
                          simpleStyle: FontStyleConstraint.montserratRegular7(
                              AppColors.black50,
                              fontWeight: FontWeight.w600),
                        ),

                        ///buy  now button
                        ButtonUI(
                          onTap:  () {
                            if(getId()==""){
                              showToastMessage(context: context, text: StringConstraint.pleaseLoginFirst);
                            }
                            else{
                              showToastMessage(context: context, text: StringConstraint.addInCart);
                              DatabaseManager.addToCartProduct(widget.productDetail);
                            }
                          },
                          padding: EdgeInsets.all(4.8),
                          width: size.width * 0.17,
                          borderRadius: BorderRadius.circular(5),
                          buttonName: StringConstraint.buyNow,
                          textStyle: FontStyleConstraint.poppinsRegular9(
                            AppColors.whiteColor,
                            fontWeight: FontWeight.w500,
                          ),
                          buttonColor: AppColors.slideActiveColor,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            top: 0.0,
            right: 0.0,
            child: InkWell(
              onTap: () {
                if (getId() == "") {
                  showToastMessage(
                      context: context,
                      text: StringConstraint.pleaseLoginFirst);
                } else {
                  Provider.of<WishListProduct>(context, listen: false)
                      .listenWishlist(GlobalList.wishlist);
                  if (GlobalList.wishlist.any((element) =>
                  element.id.toString() ==
                      widget.productDetail.id.toString())) {
                    GlobalList.wishlist.remove(widget.productDetail);
                    showToastMessage(
                        context: context,
                        text: StringConstraint.removeWishlist);
                  } else {
                    GlobalList.wishlist.add(widget.productDetail);
                    showToastMessage(
                        context: context,
                        text: StringConstraint.addWishlist);
                  }
                  setState(() {});
                }
              },
              child: Card(
                elevation: 5,
                shape: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    shape: BoxShape.circle,
                  ),
                  height: 30,
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: Icon(
                      GlobalList.wishlist.any((element) =>
                      element.id.toString() ==
                          widget.productDetail.id.toString())
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: Colors.red,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

