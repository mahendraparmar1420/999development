import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:treak_and_trail/API/Product/bloc/product_detail_bloc.dart';
import 'package:treak_and_trail/API/Product/state/product_detail_state.dart';
import 'package:treak_and_trail/Constraints/componet_constraint.dart';
import 'package:treak_and_trail/Constraints/image_constraint.dart';
import 'package:treak_and_trail/Screen/NotifyListener/controller.dart';
import 'package:treak_and_trail/Screen/product/ProductDetail/related_product_ui.dart';
import 'package:treak_and_trail/Screen/wishlist/Add_Product_wishlist_Api/addProductWishlist_bloc.dart';
import 'package:treak_and_trail/Utils/app_bar_widget.dart';
import 'package:treak_and_trail/Utils/app_utils.dart';
import 'package:treak_and_trail/Utils/global_text_span.dart';

import '../../../API/Product/entity/product_list_response.dart';
import '../../../Constraints/color_constraint.dart';
import '../../../Constraints/font_constraint.dart';
import '../../../Constraints/font_style_constraint.dart';
import '../../../Constraints/get_user_data.dart';
import '../../../Constraints/string_constraint.dart';
import '../../../Utils/ButtonUI.dart';
import '../../../Utils/Image_carousel.dart';
import '../../../Utils/custom_loader.dart';
import '../../../data/local/database_manager.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen(
      {super.key, required this.id, required this.relatedIds});

  final String id;
  final List<int> relatedIds;

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreen();
}

class _ProductDetailsScreen extends State<ProductDetailsScreen> {
  ProductDetailBloc productDetailBloc = ProductDetailBloc();
  ProductDetail? productDetail;
  List<ProductDetail> relatedProduct = [];
  AddProductWishlistBloc addProductWishlistBloc = AddProductWishlistBloc();

  bool isInWishlist = false;
  int productQTY = 0;

  /// Product Detail Listener
  productDetailViewListener() {
    productDetailBloc.productState.listen((value) async {
      if (value.isCompleted()) {
        setState(() {
          productDetail = value.data!.productDetail;
        });

        if (value.isError()) {
          StringConstraint.somethingWrong.showToast(context);
        }
      }
    });
  }

  /// Stream Builder
  Widget _ProductDetailWidget(Size size) => StreamBuilder<ProductDetailState>(
    stream: productDetailBloc.productState,
    builder: (context, snapshot) {
      if (snapshot.data?.isLoading() ?? false) {
        return Center(child: CustomLoaderOld(size: size.width * 0.2));
      }
      if (snapshot.data?.isCompleted() ?? false) {
        // Use the actual productList data to build the UI
        return productDetailWidget(size);
      }

      if (snapshot.data?.isError() ?? false) {
        // Handle error state if needed
        return const Text('Error occurred!');
      }
      return const Text('Loading...');
    },
  );

  /// Product Detail Listener
  relatedProductViewListener() {
    // relatedProductBloc.relatedProductState.listen((value) async {
    //   if (value.isCompleted()) {
    //     setState(() {
    //       // relatedProduct = value.data ?? RelatedProductResponse();
    //       relatedProduct = value.data ?? [];
    //     });
    //     // if (value.data!.data!.isNotEmpty) {
    //     //
    //     // }
    //
    //     if (value.isError()) {
    //       StringConstraint.somethingWrong.showToast(context);
    //     }
    //   }
    // });
  }

  /// Stream Builder
  // Widget _RelatedProductWidget(Size size) => StreamBuilder<RelatedProductState>(
  //       stream: relatedProductBloc.relatedProductState,
  //       builder: (context, snapshot) {
  //         if (snapshot.data?.isLoading() ?? false) {
  //           return Padding(
  //             padding: const EdgeInsets.only(top: 200),
  //             child: CustomLoaderOld(size: size.width * 0.2),
  //           );
  //         }
  //         if (snapshot.data?.isCompleted() ?? false) {
  //           // Use the actual productList data to build the UI
  //           return relatedProductWidget();
  //         }
  //         if (snapshot.data?.isError() ?? false) {
  //           // Handle error state if needed
  //           return Text('Error occurred!');
  //         }
  //         return Text('Loading...');
  //       },
  //     );

  bool isProductInWishlist() {
    return isInWishlist;
  }

  void toggleWishlist() {
    setState(() {
      isInWishlist = !isInWishlist;
    });

    if (isInWishlist == true) {
      addProductWishlistBloc.AddProductWishlistDS(widget.id);
    } else {}
  }

  @override
  void initState() {
    // TODO: implement initState

    getAll();
    getExistCartProduct();

    super.initState();
  }

  getExistCartProduct() async {
    ProductDetail? productListRes =
    await DatabaseManager.getProductById(int.parse(widget.id));
    if (productListRes != null) {
      setState(() {
        productQTY = productListRes.productQuantity ?? 1;
      });
    }
  }

  getAll() {
    productDetailBloc.shopDs(id: widget.id);
    productDetailViewListener();
  }

  String _selectedValue = 'Select Make';

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.start,
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// App Bar
            AppBarWidget(
              appName: "Product Details",
              icon: Icons.arrow_back,
              onTap: () {
                Navigator.pop(context);
              },
            ),
            WidgetSpace.verticalSpace(10),

            _ProductDetailWidget(size),
            WidgetSpace.verticalSpace(50),
          ],
        ),
      ),
      bottomSheet: SizedBox(
        height: 44,
        child: Row(
          children: [
            ///Buy button
            ButtonUI(
              onTap: () async {
                if(getId()==""){
                  showToastMessage(context: context, text: StringConstraint.pleaseLoginFirst);
                }
                else{
                  ProductDetail? productListRes =
                  await DatabaseManager.getProductById(productDetail!.id!);
                  if (productListRes != null) {
                    DatabaseManager.updateProductQuantity(
                        productDetail!.id!, productQTY + 1);
                    Provider.of<HomeTabController>(context,listen: false).changeProductTab(Tabs.cart, 2);
                    Navigator.pop(context);

                  } else {
                    DatabaseManager.addToCartProduct(productDetail!);
                    Provider.of<HomeTabController>(context,listen: false).changeProductTab(Tabs.cart, 2);

                    Navigator.pop(context);
                  }
                }
              },
              width: size.width * 0.5,
              borderRadius: BorderRadius.zero,
              textStyle: FontStyleConstraint.poppinsRegular13(
                  AppColors.whiteColor,
                  fontWeight: FontWeight.w600),
              buttonColor: AppColors.slideActiveColor,
              buttonName: "Buy now",
            ),

            ///Add to cart button
            ButtonUI(
              onTap: () async {
                ProductDetail? productListRes =
                await DatabaseManager.getProductById(productDetail!.id!);
                print("ProductID------->${productDetail?.id}");
                if (productListRes != null) {
                  print("ProductQTY------->${productListRes.productQuantity}");
                  DatabaseManager.updateProductQuantity(
                      productDetail!.id!, productQTY + 1);
                  Navigator.pop(context);
                } else {
                  DatabaseManager.addToCartProduct(productDetail!);
                  Navigator.pop(context);
                }

                /* DatabaseManager.addToCartProduct(ProductListResponse(
                  price: productDetail?.price.toString(),
                  id:productDetail?.id,
                  name:  productDetail?.name.toString(),
                  images: productDetail?.images ?? [],
                ));*/
              },
              width: size.width * 0.5,
              borderRadius: BorderRadius.zero,
              textStyle: FontStyleConstraint.poppinsRegular13(
                  AppColors.whiteColor,
                  fontWeight: FontWeight.w600),
              buttonColor: AppColors.blackColor,
              buttonName: "Add to cart",
            ),
          ],
        ),
      ),
    );
  }

  productDetailWidget(Size size) {
    // print("relate id ----------->${productDetail?.relatedIds?.toString()}");
    // var relateid1 = productDetail!.relatedIds?[0].toString();
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Product Banner
            Center(
              child: ((productDetail!.images ?? []).isNotEmpty)
                  ? ImageCarousel(
                fit: BoxFit.none,
                height: 1,
                imageList: (productDetail!.images ?? [])
                    .where((e) => e != null)
                    .map((e) => e.src!)
                    .toList(),
              )
                  : const ImageCarousel(
                imageList: [ImageConstraint.brokenImage],
                fit: BoxFit.none,
                height: 1,
              ),
            ),

            WidgetSpace.verticalSpace(10),

            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ///name of product
                  Text((productDetail!.name ?? ""),
                      overflow: TextOverflow.ellipsis,
                      style: FontStyleConstraint.poppinsRegular13(
                          AppColors.blackColor,
                          fontWeight: FontWeight.w500)),
                  WidgetSpace.verticalSpace(7),

                  ///Product is in Stock Or not
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(productDetail!.stockStatus.toString(),
                          style: FontStyleConstraint.poppinsRegular9(
                              AppColors.inStock,
                              fontWeight: FontWeight.w600)),
                      InkWell(
                        onTap: () {
                          toggleWishlist();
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
                                isProductInWishlist()
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: isProductInWishlist()
                                    ? Colors.red
                                    : Colors.grey,
                              ),
                            ),
                          ),
                        ),

                        // Icon(
                        //   isProductInWishlist()
                        //       ? Icons.favorite
                        //       : Icons.favorite_border,
                        //   color:
                        //       isProductInWishlist() ? Colors.red : Colors.grey,
                        // ),
                      )
                    ],
                  ),
                  WidgetSpace.verticalSpace(7),

                  if (productQTY > 0)
                    Container(
                      height: 30,
                      width: size.width * 0.2,
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.borderColor),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          InkWell(
                            onTap: () {
                              setState(() {
                                if ((productQTY) > 0) {
                                  setState(() {
                                    productQTY -= 1;
                                  });

                                  if (productQTY == 0) {
                                    DatabaseManager.removeProductFromCart(
                                        int.parse(widget.id));
                                  }
                                }
                              });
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
                            padding: const EdgeInsets.only(left: 6.0, right: 6),
                            child: Text(
                              "$productQTY",
                              style: FontStyleConstraint.poppinsSemiBold9(
                                  AppColors.blackColor),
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
                              setState(() {
                                productQTY += 1;
                              });
                            },
                            child: const Icon(
                              Icons.add,
                              size: 15, //18
                            ),
                          )
                        ],
                      ),
                    ),

                  WidgetSpace.verticalSpace(7),

                  ///Product Price
                  Text("\$${productDetail?.price.toString()}",
                      style: FontStyleConstraint.poppinsRegular13(
                          AppColors.slideActiveColor,
                          fontWeight: FontWeight.w600)),

                  ///Interest show
                  // Row(
                  //   children: [
                  //     Text("or 4 interest-free payments of \$36.24 with",
                  //         style: FontStyleConstraint.poppinsRegular12(
                  //             AppColors.descriptionSub,
                  //             fontWeight: FontWeight.w400)),
                  //     SizedBox(
                  //       width: size.width * 0.02,
                  //     ),
                  //     Image.asset(
                  //       "assets/images/afterpay-button-green-black-logo-860x298 1.png",
                  //       height: 14,
                  //     )
                  //   ],
                  // ),
                  const Divider(
                    thickness: 1,
                    color: AppColors.normalDivider,
                  ),

                  ///Richtextspan
                  GlobalTextSpan(
                    boldtext: "SKU: ",
                    simpletext: productDetail!.sku.toString(),
                    boldStyle: const TextStyle(
                        fontSize: 12,
                        fontFamily: FontConstraint.poppinsRegular,
                        color: AppColors.blackColor,
                        fontWeight: FontWeight.w400),
                    simpleStyle: const TextStyle(
                        fontSize: 12,
                        fontFamily: FontConstraint.poppinsRegular,
                        color: AppColors.black50,
                        fontWeight: FontWeight.w400),
                  ),

                  ///Categories name
                  GlobalTextSpan(
                    boldtext: "Categories: ",
                    simpletext: productDetail!.categories![0].name.toString(),
                    boldStyle: const TextStyle(
                        fontSize: 12,
                        fontFamily: FontConstraint.poppinsRegular,
                        color: AppColors.blackColor),
                    simpleStyle: const TextStyle(
                        fontSize: 12,
                        fontFamily: FontConstraint.poppinsRegular,
                        color: AppColors.black50,
                        fontWeight: FontWeight.w400),
                  ),

                  WidgetSpace.verticalSpace(18),

                  ///Description text
                  Text("Description",
                      style: FontStyleConstraint.poppinsRegular18(
                          AppColors.blackColor,
                          fontWeight: FontWeight.w600)),
                  WidgetSpace.verticalSpace(5),

                  ///Description of product
                  Text("POD 15 Amp to 10 Amp Adapter RCD protection",
                      style: FontStyleConstraint.poppinsRegular13(
                          AppColors.descriptionMain,
                          fontWeight: FontWeight.w400)),

                  WidgetSpace.verticalSpace(7),

                  ///Description of product
                  Text(
                    productDetail!.description.toString(),
                    style: FontStyleConstraint.poppinsRegular9(
                        AppColors.c848484,
                        fontWeight: FontWeight.w400),
                  ),
                  WidgetSpace.verticalSpace(13),

                  ///Additional information
                  Text("Additional Information",
                      style: FontStyleConstraint.poppinsRegular18(
                          AppColors.blackColor,
                          fontWeight: FontWeight.w600)),

                  WidgetSpace.verticalSpace(10),

                  ///Additional Information
                   Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GlobalTextSpan(
                          boldtext: "Weight - ",
                          simpletext: productDetail!.weight.toString(),
                          boldStyle: const TextStyle(
                              fontSize: 12,
                              fontFamily: FontConstraint.poppinsRegular,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textSpanMain),
                          simpleStyle: const TextStyle(
                              fontSize: 12,
                              fontFamily: FontConstraint.poppinsRegular,
                              color: AppColors.textSpanSub)),
                      GlobalTextSpan(
                          boldtext: "Dimensions - ",
                          simpletext: "37 x 14 x 11 Cm",
                          boldStyle: TextStyle(
                              fontSize: 12,
                              fontFamily: FontConstraint.poppinsRegular,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textSpanMain),
                          simpleStyle: TextStyle(
                              fontSize: 12,
                              fontFamily: FontConstraint.poppinsRegular,
                              color: AppColors.textSpanSub)),
                      GlobalTextSpan(
                          boldtext: "Brand - ",
                          simpletext: "POD",
                          boldStyle: TextStyle(
                              fontSize: 12,
                              fontFamily: FontConstraint.poppinsRegular,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textSpanMain),
                          simpleStyle: TextStyle(
                              fontSize: 12,
                              fontFamily: FontConstraint.poppinsRegular,
                              color: AppColors.textSpanSub))
                    ],
                  ),

                  WidgetSpace.verticalSpace(19),

                  ///Related products
                  Center(
                    child: Text("Related Products",
                        style: FontStyleConstraint.poppinsRegular18(
                            AppColors.blackColor,
                            fontWeight: FontWeight.w600)),
                  ),

                  WidgetSpace.verticalSpace(15),

                  ///Related Product List
                  RelatedProductUI(relatedIds: widget.relatedIds),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
