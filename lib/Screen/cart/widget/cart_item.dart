import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:treak_and_trail/API/Product/entity/product_list_response.dart';
import 'package:treak_and_trail/Utils/image_helper.dart';
import 'package:treak_and_trail/data/enumration.dart';

import '../../../Constraints/color_constraint.dart';
import '../../../Constraints/componet_constraint.dart';
import '../../../Constraints/font_style_constraint.dart';
import '../../../Constraints/route_constraint.dart';
import '../../../Constraints/string_constraint.dart';
import '../../../Utils/global_text_span.dart';

class CartItem extends StatefulWidget {
  final ProductDetail productModel;
  final Future<void> Function()? productOnTap;

  CartItem({Key? key, required this.productModel, required this.onActionClick, this.productOnTap})
      : super(key: key);
  final Function(ProductDetail, String) onActionClick;

  @override
  State<CartItem> createState() => _CartItemState();
}

class _CartItemState extends State<CartItem> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: InkWell(
        onTap: widget.productOnTap,
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.borderColors.withOpacity(0.3),
            borderRadius: BoxDecorationCustom.borderRadius8,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ///image
              Container(
                width: size.width * 0.32,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  borderRadius: BoxDecorationCustom.borderRadius8,
                  color: AppColors.whiteColor,
                ),
                child: AspectRatio(
                  aspectRatio: 1.1,
                  child: ClipRRect(
                    borderRadius: BoxDecorationCustom.borderRadius8,
                    child: ViewImage(
                      url: widget.productModel.productImage.toString(),
                      // fit: BoxFit.fill,
                    ),
                  ),
                ),
              ),

              ///product details
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: SizedBox(
                  height: 100,
                  width: size.width * 0.4,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ///product name
                      Text(
                        widget.productModel.name.toString(),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: FontStyleConstraint.montserratRegular12(
                            AppColors.profileText,
                            fontWeight: FontWeight.w500),
                      ),

                      ///Item Increment and Decrement
                      Container(
                        height: 30,
                        width: size.width * 0.2,
                        decoration: BoxDecoration(
                          // borderRadius: BoxDecorationCustom.borderRadius6,
                          border: Border.all(color: AppColors.borderColor),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            InkWell(
                              onTap: () {
                                widget.onActionClick(
                                    widget.productModel,
                                    describeEnum(
                                        ProductAction.decreaseQuantity));
                              },
                              child: const Icon(
                                Icons.remove,
                                size: 15, //18
                              ),
                            ),
                            Container(
                              height: 27,
                              decoration: BoxDecoration(
                                border: Border.all(
                                    color: AppColors.borderColor, width: 0.6),
                              ),
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.only(left: 6.0, right: 6),
                              child: Text(
                                  "${widget.productModel.productQuantity ?? 1}",
                                  style: FontStyleConstraint.poppinsSemiBold10(
                                      AppColors.blackColor)
                                  // .copyWith(fontSize: 12),
                                  ),
                            ),
                            Container(
                              height: 27,
                              decoration: BoxDecoration(
                                border: Border.all(
                                    color: AppColors.borderColor, width: 0.6),
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                widget.onActionClick(
                                    widget.productModel,
                                    describeEnum(
                                        ProductAction.increaseQuantity));
                              },
                              child: const Icon(
                                Icons.add,
                                size: 15, //18
                              ),
                            )
                          ],
                        ),
                      ),

                      ///product price
                      GlobalTextSpan(
                          boldtext:
                              "${StringConstraint.currencySymbol}${widget.productModel.price}",
                          simpletext: StringConstraint.gstInc,
                          boldStyle: FontStyleConstraint.montserratRegular14(
                              AppColors.slideActiveColor,
                              fontWeight: FontWeight.w600),
                          simpleStyle: FontStyleConstraint.montserratRegular9(
                              AppColors.textSpanSub,
                              fontWeight: FontWeight.w600))
                      // WidgetSpace.verticalSpace(5),
                    ],
                  ),
                ),
              ),

              ///Close
              SizedBox(
                height: 25,
                width: 25,
                child: FloatingActionButton(
                  onPressed: () {
                    widget.onActionClick(widget.productModel,
                        describeEnum(ProductAction.delete));
                  },
                  elevation: 3,
                  backgroundColor: AppColors.whiteColor,
                  child: const Icon(
                    Icons.close,
                    color: AppColors.blackColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
