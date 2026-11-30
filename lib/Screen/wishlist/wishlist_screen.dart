import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:treak_and_trail/API/Product/entity/product_list_response.dart';
import 'package:treak_and_trail/Constraints/color_constraint.dart';
import 'package:treak_and_trail/Constraints/componet_constraint.dart';
import 'package:treak_and_trail/Constraints/font_style_constraint.dart';
import 'package:treak_and_trail/Constraints/image_constraint.dart';
import 'package:treak_and_trail/Constraints/string_constraint.dart';
import 'package:treak_and_trail/Screen/NotifyListener/controller.dart';
import 'package:treak_and_trail/Utils/product_%20view.dart';
//import 'package:treak_and_trail/Utils/product_%20view.dart';


import '../../Constraints/route_constraint.dart';
import '../../Utils/app_bar_widget.dart';
import '../../Utils/product_view.dart';

import '../../Utils/app_bar_widget.dart';
import '../../data/local/database_manager.dart';

class WishListScreen extends StatefulWidget {
  const WishListScreen({super.key});

  @override
  State<WishListScreen> createState() => _WishListScreenState();
}

class _WishListScreenState extends State<WishListScreen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  ProductDetail productDetail=ProductDetail();

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// App Bar
            AppBarWidget(
              appName: "WishList Screen",
              icon: Icons.arrow_back,
              onTap: () {
                Navigator.pop(context);
              },
            ),

            Expanded(
              child: SingleChildScrollView(
                  child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    WidgetSpace.verticalSpace(12),
                    GlobalList.wishlist.isEmpty
                        ? buildEmptyWishlist() // Show empty wishlist UI
                        : buildNonEmptyWishlist(size), //

                  ],
                ),
              )),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildEmptyWishlist() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              StringConstraint.wishList,
              style: FontStyleConstraint.montserratRegular15(
                AppColors.textSpanMain,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        WidgetSpace.verticalSpace(10),

        ///image
        AspectRatio(
          aspectRatio: 1.6,
          child: Image.asset(
            "assets/images/wishlistEmpty.png",
          ),
        ),

        ///empty list text
        Text(
          StringConstraint.emptyWishlit,
          style: FontStyleConstraint.montserratRegular14(
            AppColors.blackColor,
            fontWeight: FontWeight.w500,
          ),
        ),
        WidgetSpace.verticalSpace(10),

        ///empty list  text
        Text(
          StringConstraint.emptyWishlit1,
          textAlign: TextAlign.center,
          style: FontStyleConstraint.montserratRegular10(
            AppColors.textSpanSub,
            fontWeight: FontWeight.w400,
          ),
        ),
        WidgetSpace.verticalSpace(20),
        InkWell(
          onTap: (){
            Navigator.pop(context);
            Provider.of<HomeTabController>(context,listen: false).changeProductTab(Tabs.product, 1);
          },
          child: Text(
            StringConstraint.returnToShop,
            textAlign: TextAlign.center,
            style: FontStyleConstraint.montserratRegular12(
              AppColors.textSpanMain,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }

  Widget buildNonEmptyWishlist(Size size) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            StringConstraint.wishList,
            style: FontStyleConstraint.montserratRegular15(
              AppColors.textSpanMain,
              fontWeight: FontWeight.w600,
            ),
          ),
          WidgetSpace.verticalSpace(10),
          Text(
            StringConstraint.yourProductWishList,
            style: FontStyleConstraint.montserratRegular15(
              AppColors.textSpanSub,
              fontWeight: FontWeight.w400,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                StringConstraint.addProduct,
                style: FontStyleConstraint.montserratRegular12(
                  AppColors.textSpanMain,
                  fontWeight: FontWeight.w400,
                ),
              ),
              WidgetSpace.horizontalSpace(20),
              InkWell(
                onTap: (){
                  GlobalList.wishlist.clear();
                  setState(() {
                  });
                },
                child: Text(
                  StringConstraint.clearAll,
                  style: FontStyleConstraint.montserratRegular12(
                    AppColors.textSpanMain,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
          WidgetSpace.verticalSpace(15),

          ///List Of Product
      GridView.builder(
        itemCount: GlobalList.wishlist.length,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 192,
          mainAxisExtent: 200,
          crossAxisSpacing: 10.0,
          mainAxisSpacing: 10.0,
        ),
        itemBuilder: (BuildContext context, int subIndex) {
          return InkWell(
            onTap: (){
              Navigator.pushNamed(
                  context, RouteNameConstraint.productDetailsScreen,
                  arguments: {
                    "productId": "${GlobalList.wishlist[subIndex].id ?? ""}",
                    "relatedIds": GlobalList.wishlist[subIndex].relatedIds
                  });
            },
            child: ProductCard(
                productImage:  GlobalList.wishlist[subIndex].images!.isEmpty
                    ? ""
                    : GlobalList.wishlist[subIndex].images![0].src ?? "",
                productTitle: GlobalList.wishlist[subIndex].name!,
                productPrice: GlobalList.wishlist[subIndex].price!,
                productDetail: GlobalList.wishlist[subIndex]
            ),
          );
        },
      ),
        ],
      ),
    );
  }
}
