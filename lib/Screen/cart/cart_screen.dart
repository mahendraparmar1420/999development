import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:treak_and_trail/Screen/cart/widget/cart_item.dart';
import 'package:treak_and_trail/Utils/ButtonUI.dart';
import 'package:treak_and_trail/Utils/helper.dart';
import 'package:treak_and_trail/data/local/database_manager.dart';
import '../../API/Product/entity/product_list_response.dart';
import '../../Constraints/color_constraint.dart';
import '../../Constraints/componet_constraint.dart';
import '../../Constraints/font_style_constraint.dart';
import '../../Constraints/route_constraint.dart';
import '../../Constraints/string_constraint.dart';
import '../../data/enumration.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});



  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
 List<ProductDetail> cartList = [];
 double totalPrice = 0.0;
  @override
  void initState() {
    getCartListData();
    super.initState();
  }

  getCartListData() async {
    cartList = await DatabaseManager.getProductCartList();
    updateTotalPrice();
    setState(() {
      cartList;
    });
  }

  updateTotalPrice() async {
    totalPrice = await Helper.getTotalProductPriceByNumberOfQuantity();
    setState(() {
      totalPrice;
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
          child: Column(
        children: [
          ///App bar
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.menu, size: 30),
                Image.asset("assets/images/999logo_m_300x.png",
                    height: size.width * 0.07),
                Padding(
                  padding: EdgeInsets.only(right: 3),
                  child: ImageIcon(
                    AssetImage("assets/images/search.png"),
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
          WidgetSpace.verticalSpace(10),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ///Cart text
                    Text(StringConstraint.cart,
                        style: FontStyleConstraint.montserratRegular14(
                            AppColors.textSpanMain,
                            fontWeight: FontWeight.w600)),
                    WidgetSpace.verticalSpace(10),

                    ///List of Product
                    cartList.isNotEmpty?
                    ListView.builder(
                        physics: const BouncingScrollPhysics(),
                        shrinkWrap: true,
                        scrollDirection: Axis.vertical,
                        itemCount: cartList.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.all(1.0),
                            child: InkWell(
                              onTap: () {

                              },
                              child: CartItem(productModel: cartList[index],
                                  productOnTap: () =>  Navigator.pushNamed(
                                      context, RouteNameConstraint.productDetailsScreen,
                                      arguments: {
                                        "productId": "${cartList[index].id}"
                                      }),
                                  onActionClick: (cartObj,actionType) async {
                                   if(actionType == describeEnum(ProductAction.delete)){
                                     setState(() {
                                       showRemoveConfirmationDialog(cartList[index]);
                                     });
                                     updateTotalPrice();
                                   }
                                   else if(actionType == describeEnum(ProductAction.increaseQuantity)){

                                     setState(() {
                                       cartObj.productQuantity = (cartObj.productQuantity??0) + 1;
                                     });
                                     await DatabaseManager.updateProductQuantity(cartObj.id??0, cartObj.productQuantity??0);
                                     updateTotalPrice();
                                   }
                                   else if(actionType == describeEnum(ProductAction.decreaseQuantity)){
                                     if((cartObj.productQuantity??1)>1){
                                       setState(() {
                                         cartObj.productQuantity = (cartObj.productQuantity??0) - 1;
                                       });
                                       await DatabaseManager.updateProductQuantity(cartObj.id??0, cartObj.productQuantity??0);
                                       updateTotalPrice();
                                     }else{
                                       setState(() {
                                         showRemoveConfirmationDialog(cartList[index]);
                                       });
                                       updateTotalPrice();
                                     }
                                   }
                                  }),
                            ),
                          );
                        }):Center(child: Text("No Cart Data Found.")),
                    WidgetSpace.verticalSpace(10),
                    Divider(
                      thickness: 1.2,
                      color: AppColors.textSpanSub,
                    ),
                    WidgetSpace.verticalSpace(10),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ///total Amount text
                        Text(
                          StringConstraint.totalAmount,
                          style: FontStyleConstraint.montserratRegular13(
                              AppColors.blackColor,
                              fontWeight: FontWeight.w600),
                        ),

                        /// total price
                        Text(
                          "${StringConstraint.currencySymbol}${totalPrice}",
                          style: FontStyleConstraint.montserratRegular15(
                              AppColors.slideActiveColor,
                              fontWeight: FontWeight.w600),
                        )
                      ],
                    ),
                    WidgetSpace.verticalSpace(15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        ///total Amount text
                        Text(
                          StringConstraint.includeShipping,
                          style: FontStyleConstraint.montserratRegular11(
                              AppColors.color7F7F7F,
                              fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                    WidgetSpace.verticalSpace(40),

                    ///checkout button
                    Center(
                      child: ButtonUI(
                          onTap: () {
                            if(cartList.isNotEmpty) {
                              Navigator.pushNamed(
                                  context, RouteNameConstraint.checkOutScreen);
                            }
                            else{
                              showToastMessage(context: context, text: StringConstraint.pleaseAddToCart);
                            }
                          },
                          width: 200,
                          buttonName: StringConstraint.checkOut,
                          borderRadius: BorderRadius.circular(8),
                          textStyle: FontStyleConstraint.montserratRegular14(
                              AppColors.whiteColor,
                              fontWeight: FontWeight.w600),
                          buttonColor: AppColors.blackColor),
                    ),
                    WidgetSpace.verticalSpace(10),
                  ],
                ),
              ),
            ),
          )
        ],
      )),
    );
  }
 Future<void> showRemoveConfirmationDialog(ProductDetail cartItem) async {
   return showDialog<void>(
     context: context,
     barrierDismissible: false,
     builder: (BuildContext context) {
       return AlertDialog(
         title: const Text('Remove Product'),
         content: const Text('Are you sure you want to remove this product from the cart?'),
         actions: <Widget>[
           TextButton(
             child: Text('Cancel',style: FontStyleConstraint.montserratRegular14(AppColors.slideActiveColor,fontWeight: FontWeight.w600)),
             onPressed: () {
               Navigator.of(context).pop();
             },
           ),
           TextButton(
             child: Text('Remove',style: FontStyleConstraint.montserratRegular14(AppColors.slideActiveColor,fontWeight: FontWeight.w600)),
             onPressed: () {
               setState(() {
                 cartList.remove(cartItem);
                 DatabaseManager.removeProductFromCart(cartItem.id ?? 0);
               });
               updateTotalPrice();
               Navigator.of(context).pop();
             },
           ),
         ],
       );
     },
   );
 }

}
