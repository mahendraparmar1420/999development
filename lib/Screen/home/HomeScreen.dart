/// File Name :HomeScreen.dart
/// Created by: Mahendra Parmar
/// Created Date : 20-Nov-2023
/// Purpose : Home Screen view

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:treak_and_trail/API/Category/bloc/category_bloc.dart';
import 'package:treak_and_trail/API/Category/state/category_state.dart';
import 'package:treak_and_trail/API/Product/bloc/product_list_bloc.dart';
import 'package:treak_and_trail/API/Product/entity/product_list_request.dart';
import 'package:treak_and_trail/API/Product/state/product_list_state.dart';
import 'package:treak_and_trail/Constraints/color_constraint.dart';
import 'package:treak_and_trail/Constraints/componet_constraint.dart';
import 'package:treak_and_trail/Constraints/get_user_data.dart';
import 'package:treak_and_trail/Constraints/shared_preference.dart';
import 'package:treak_and_trail/Constraints/string_constraint.dart';
import 'package:treak_and_trail/Screen/home/select_make_Api/makeList_bloc.dart';
import 'package:treak_and_trail/Screen/home/select_make_Api/makeList_response.dart';
import 'package:treak_and_trail/Utils/ButtonUI.dart';
import 'package:treak_and_trail/Utils/app_utils.dart';
import 'package:treak_and_trail/Utils/category_card.dart';
import 'package:treak_and_trail/Utils/image_helper.dart';

import '../../API/Category/entity/category_response.dart';
import '../../API/Product/entity/product_list_response.dart';
import '../../Constraints/font_style_constraint.dart';
import '../../Constraints/image_constraint.dart';
import '../../Constraints/route_constraint.dart';
import '../../Constraints/shared_prefrence_constraint.dart';
import '../../Utils/Global_dropdown.dart';
import '../../Utils/Image_carousel.dart';
import '../../Utils/custom_loader.dart';
import '../../data/local/database_manager.dart';
import '../../main.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {


  @override
  void initState() {
    // TODO: implement initState
    getAll();
    super.initState();
  }

  //NewProductBloc newProductBloc = NewProductBloc();
  List<ProductDetail> newProduct = [];
  CategoryBloc productCategoriesBloc = CategoryBloc();
  List<Category> productCategories = [];
  MakeListBloc makeListBloc = MakeListBloc();
  List<MakeListResponse> makeList = [];
  List<MakeListResponse> makeList2 = [];
  List<MakeListResponse> makeList3 = [];
  String currentDropDownType = SelectDrop.DoropDown1.name;
  String slug= "" ;

  ProductListBloc productListBloc = ProductListBloc();
   MakeListResponse? _makeListResponseYear;
   MakeListResponse? _makeListResponseModel;
   MakeListResponse? _makeListResponseMake;


  getAll() {
    productListBloc.shopDs(
        productListRequest: ProductListRequest(
            include: [],
            order: "asc",
            orderby: "date",
            page: 1,
            perPage: 10,
            status: "publish"));
    productListViewListener();
    productCategoriesBloc.categoryDs();
    productCategoriesViewListener();
    makeListBloc.MakeListDS("");
    makeViewListener();
  }

  /// Product Categories Listener
  productCategoriesViewListener() {
    productCategoriesBloc.categoryState.listen((value) async {
      if (value.isCompleted()) {
        setState(() {
          productCategories = value.data!.categoryList!;
        });
        // if (value.data!.data!.isNotEmpty) {
        //
        // }
        if (value.isError()) {
          StringConstraint.somethingWrong.showToast(context);
        }
      }
    });
  }

  makeViewListener() {
    makeListBloc.makeListState.listen((value) async {
      if (value.isCompleted()) {
        setState(() {
          if (currentDropDownType == SelectDrop.DoropDown1.name) {
            makeList.clear();
            makeList2.clear();
            makeList3.clear();
            makeList = value.data ?? [];
             if(makeList.isNotEmpty){
                makeList.insert(0, MakeListResponse(name: "Select Make",slug: "",termId: ""));
               _makeListResponseMake = makeList[0];
             }
          } else if (currentDropDownType == SelectDrop.DoropDown2.name) {
            makeList2.clear();
            makeList3.clear();
            makeList2 = value.data ?? [];
            makeList2.insert(0, MakeListResponse(name: "Select Model",slug: "",termId: ""));
            _makeListResponseModel = makeList2[0];
          } else if (currentDropDownType == SelectDrop.DoropDown3.name) {
            makeList3 = value.data ?? [];
            makeList3.insert(0, MakeListResponse(name: "Select Year",slug: "",termId: ""));
            _makeListResponseYear = makeList3[0];
          }
        });
        // if (value.data!.data!.isNotEmpty) {
        //
        // }
        if (value.isError()) {
          StringConstraint.somethingWrong.showToast(context);
        }
      }
    });
  }

  /// Stream Builder
  Widget _ProductCategoriesWidget(
      Size size, List<Category> productCategories) =>
      StreamBuilder<CategoryState>(
        stream: productCategoriesBloc.categoryState,
        builder: (context, snapshot) {
          if (snapshot.data?.isLoading() ?? false) {
            return Center(child: CustomLoaderOld(size: size.width * 0.2));
          }
          if (snapshot.data?.isCompleted() ?? false) {
            // Use the actual productList data to build the UI
            return categoriesWidget(context);
          }
          if (snapshot.data?.isError() ?? false) {
            // Handle error state if needed
            return Text('Error occurred!');
          }
          return Text('Loading...');
        },
      );

  /// Product List Listener
  productListViewListener() {
    productListBloc.shopState.listen((value) async {
      if (value.isCompleted()) {
        setState(() {
          newProduct = value.data!.productList!;
        });
        // if (value.data!.data!.isNotEmpty) {
        //
        // }
        if (value.isError()) {
          StringConstraint.somethingWrong.showToast(context);
        }
      }
    });
  }

  /// Stream Builder
  Widget _ProductListWidget(Size size, List<ProductDetail> newProduct) =>
      StreamBuilder<ProductListState>(
        stream: productListBloc.shopState,
        builder: (context, snapshot) {
          if (snapshot.data?.isLoading() ?? false) {
            return Center(child: CustomLoaderOld(size: size.width * 0.2));
          }
          if (snapshot.data?.isCompleted() ?? false) {
            // Use the actual productList data to build the UI
            return featuredProductWidget(size);
          }
          if (snapshot.data?.isError() ?? false) {
            // Handle error state if needed
            return Text('Error occurred!');
          }
          return Text('Loading...');
        },
      );

  String _selectedValue = 'Select Make';

  var selectedMakeValue = "";
  var selectedModelValue = "Select Model";
  var selectedYear = "Select Year";

  List<String> categoriesImage = [
    ImageConstraint.engine,
    ImageConstraint.transmission,
    ImageConstraint.exhausts,
    ImageConstraint.interior,
    ImageConstraint.suspension,
  ];
  List<String> categoriesText = [
    StringConstraint.engine,
    StringConstraint.transmission,
    StringConstraint.exhausts,
    StringConstraint.interior,
    StringConstraint.suspension,
  ];

  getExistCartProduct(int index) async {
    ProductDetail? productListRes = await DatabaseManager.getProductById(
        int.parse("${newProduct[index].id}"));
    if (productListRes != null) {
      newProduct[index].productQuantity = productListRes.productQuantity ?? 1;
      setState(() {});
    } else {
      newProduct[index].productQuantity = 1;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      drawer: Container(
        width: MediaQuery.of(context).size.width * 0.6,
        child: buildDrawer(),
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// App Bar
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Icons.menu, size: 30),
                  Image.asset("assets/images/999logo_m_300x.png",
                      height: size.width * 0.07),
                  InkWell(
                    onTap: () {
                      Navigator.pushNamed(
                          context, RouteNameConstraint.searchScreen);
                    },
                    child: const Padding(
                      padding: EdgeInsets.only(right: 3),
                      child: ImageIcon(
                        AssetImage("assets/images/search.png"),
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            /// Categories
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    /// Banner
                    const ImageCarousel(
                      height: 20,
                      fit: BoxFit.fill,
                      imageList: [
                        ImageConstraint.banner1,
                        ImageConstraint.banner1,
                        ImageConstraint.banner1,
                        ImageConstraint.banner1,
                      ],
                    ),

                    WidgetSpace.verticalSpace(10),
                    Padding(
                      padding: EdgeInsets.only(top: 20, left: 15, right: 15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ///DropDown
                          Stack(
                            children: [
                              Image.asset(
                                ImageConstraint.dropBackground,
                                fit: BoxFit.fill,
                                height: 200,
                              ),
                              Center(
                                child: Padding(
                                  padding: EdgeInsets.only(top: 23, bottom: 23),
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      ///Select Make DropDown

                                      Container(
                                        width:
                                        MediaQuery.of(context).size.width *
                                            0.7,
                                        height:
                                        MediaQuery.of(context).size.height *
                                            0.06,
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                              color: Colors.white, width: 2),
                                          borderRadius:
                                          BorderRadius.circular(4),
                                          color: Colors.white.withOpacity(0.2),
                                        ),
                                        child: DropdownButtonFormField<MakeListResponse>(
                                          value: _makeListResponseMake,
                                          hint: Text("Select Make",
                                              style: FontStyleConstraint
                                                  .montserratRegular14(
                                                  AppColors.whiteColor)),
                                          dropdownColor: Colors.white,
                                          decoration: const InputDecoration(
                                            border: InputBorder.none,
                                            contentPadding: EdgeInsets.only(
                                                bottom: 12, left: 8, right: 8),
                                          ),
                                          icon: Icon(Icons.arrow_drop_down,
                                              color: Colors.white, size: 30),

                                          selectedItemBuilder:
                                              (BuildContext context) {
                                            return makeList
                                                .map((MakeListResponse items) {
                                              return Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 5.0),
                                                child: Text(
                                                    items.name.toString(),
                                                    style: FontStyleConstraint
                                                        .montserratRegular12(
                                                        AppColors
                                                            .whiteColor,
                                                        fontWeight:
                                                        FontWeight
                                                            .w900)),
                                              );
                                            }).toList();
                                          },
                                          style: FontStyleConstraint
                                              .montserratRegular12(
                                              AppColors.blackColor,
                                              fontWeight: FontWeight.w900),
                                          onChanged:
                                              (MakeListResponse? newValue) {
                                            setState(() {

                                              currentDropDownType = SelectDrop.DoropDown2.name;
                                              makeListBloc.MakeListDS(newValue?.slug??"");
                                            });
                                          },
                                          items: makeList.map<
                                              DropdownMenuItem<
                                                  MakeListResponse>>(
                                                  (MakeListResponse items) {
                                                return DropdownMenuItem<
                                                    MakeListResponse>(
                                                  value: items,
                                                  child: Container(
                                                    color: Colors.transparent,
                                                    child: Text(
                                                        items.name.toString(),
                                                        style: FontStyleConstraint
                                                            .montserratRegular12(
                                                            AppColors
                                                                .blackColor,
                                                            fontWeight:
                                                            FontWeight
                                                                .w900)),
                                                  ),
                                                );
                                              }).toList(),
                                        ),
                                      ),
                                      WidgetSpace.verticalSpace(10),

                                      Container(
                                        width:
                                        MediaQuery.of(context).size.width *
                                            0.7,
                                        height:
                                        MediaQuery.of(context).size.height *
                                            0.06,
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                              color: Colors.white, width: 2),
                                          borderRadius:
                                          BorderRadius.circular(4),
                                          color: Colors.white.withOpacity(0.2),
                                        ),
                                        child: DropdownButtonFormField<
                                            MakeListResponse>(
                                          hint: Text("Select Model",
                                              style: FontStyleConstraint
                                                  .montserratRegular14(
                                                  AppColors.whiteColor)),
                                          // dropdownColor: Colors.white,
                                          decoration: const InputDecoration(
                                            border: InputBorder.none,
                                            contentPadding: EdgeInsets.only(
                                                bottom: 12, left: 8, right: 8),
                                          ),
                                          icon: const Icon(Icons.arrow_drop_down,
                                              color: Colors.white, size: 30),
                                          value: _makeListResponseModel,

                                          selectedItemBuilder:
                                              (BuildContext context) {
                                            return makeList2
                                                .map((MakeListResponse items) {
                                              return Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 5.0),
                                                child: Text(
                                                    items.name.toString(),
                                                    style: FontStyleConstraint
                                                        .montserratRegular12(
                                                        AppColors
                                                            .whiteColor,
                                                        fontWeight:
                                                        FontWeight
                                                            .w900)),
                                              );
                                            }).toList();
                                          },
                                          style: FontStyleConstraint
                                              .montserratRegular12(
                                              AppColors.blackColor,
                                              fontWeight: FontWeight.w900),
                                          onChanged:
                                              (MakeListResponse? newValue) {
                                            setState(() {
                                              currentDropDownType = SelectDrop.DoropDown3.name;
                                              makeListBloc.MakeListDS(newValue?.slug??"");
                                            });
                                          },
                                          items: makeList2.map<
                                              DropdownMenuItem<
                                                  MakeListResponse>>(
                                                  (MakeListResponse items) {
                                                return DropdownMenuItem<
                                                    MakeListResponse>(
                                                  value: items,
                                                  child: Container(
                                                    color: Colors.transparent,
                                                    child: Text(
                                                        items.name.toString(),
                                                        style: FontStyleConstraint
                                                            .montserratRegular12(
                                                            AppColors
                                                                .blackColor,
                                                            fontWeight:
                                                            FontWeight
                                                                .w900)),
                                                  ),
                                                );
                                              }).toList(),
                                        ),
                                      ),
                                      WidgetSpace.verticalSpace(10),

                                      Container(
                                        width:
                                        MediaQuery.of(context).size.width *
                                            0.7,
                                        height:
                                        MediaQuery.of(context).size.height *
                                            0.06,
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                              color: Colors.white, width: 2),
                                          borderRadius:
                                          BorderRadius.circular(4),
                                          color: Colors.white.withOpacity(0.2),
                                        ),
                                        child: DropdownButtonFormField<
                                            MakeListResponse>(
                                          hint: Text("Select year",
                                              style: FontStyleConstraint
                                                  .montserratRegular14(
                                                  AppColors.whiteColor)),
                                          dropdownColor: Colors.white,
                                          decoration: InputDecoration(
                                            border: InputBorder.none,
                                            contentPadding: EdgeInsets.only(
                                                bottom: 12, left: 8, right: 8),
                                          ),
                                          icon: Icon(Icons.arrow_drop_down,
                                              color: Colors.white, size: 30),
                                          value: _makeListResponseYear,
                                          selectedItemBuilder:
                                              (BuildContext context) {
                                            return makeList3
                                                .map((MakeListResponse items) {
                                              return Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 5.0),
                                                child: Text(
                                                    items.name.toString(),
                                                    style: FontStyleConstraint
                                                        .montserratRegular12(
                                                        AppColors
                                                            .whiteColor,
                                                        fontWeight:
                                                        FontWeight
                                                            .w900)),
                                              );
                                            }).toList();
                                          },
                                          style: FontStyleConstraint
                                              .montserratRegular12(
                                              AppColors.blackColor,
                                              fontWeight: FontWeight.w900),
                                          onChanged:
                                              (MakeListResponse? newValue) {
                                            setState(() {
                                              slug = newValue?.slug??"";
                                              // makeListBloc.MakeListDS(newValue.slug.toString());
                                            });
                                          },
                                          items: makeList3.map<
                                              DropdownMenuItem<
                                                  MakeListResponse>>(
                                                  (MakeListResponse items) {
                                                return DropdownMenuItem<
                                                    MakeListResponse>(
                                                  value: items,
                                                  child: Container(
                                                    color: Colors.transparent,
                                                    child: Text(
                                                        items.name.toString(),
                                                        style: FontStyleConstraint
                                                            .montserratRegular12(
                                                            AppColors
                                                                .blackColor,
                                                            fontWeight:
                                                            FontWeight
                                                                .w900)),
                                                  ),
                                                );
                                              }).toList(),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          WidgetSpace.verticalSpace(13),

                          /// Submit Button
                          Center(
                            child: ButtonUI(
                              onTap: () {
                                Navigator.pushNamed(
                                    context, RouteNameConstraint.selectedProductListScreen,arguments: {
                                  "slug": slug
                                });
                                print("year---->${slug}");
                              },
                              width: size.width * 0.4,
                              padding: const EdgeInsets.all(7),
                              borderRadius: BorderRadius.circular(5),
                              buttonName: StringConstraint.submit,
                              textStyle: FontStyleConstraint.montserratBold15(
                                  AppColors.whiteColor),
                              buttonColor: AppColors.slideActiveColor,
                            ),
                          ),

                          WidgetSpace.verticalSpace(40),

                          /// Categories text
                          InkWell(
                            onTap: () {
                              Navigator.pushNamed(context,
                                  RouteNameConstraint.categoriesScreen);
                            },
                            child: Text(StringConstraint.categories,
                                style: FontStyleConstraint.montserratRegular19(
                                    AppColors.blackShade,
                                    fontWeight: FontWeight.w600)),
                          ),
                          WidgetSpace.verticalSpace(15),

                          ///Categories
                          _ProductCategoriesWidget(size, productCategories),
                          WidgetSpace.verticalSpace(40),

                          /// Best Product banner
                          Image.asset(ImageConstraint.bestProduct),
                          WidgetSpace.verticalSpace(50),

                          Container(
                            // color: Colors.pink,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(StringConstraint.featureProduct,
                                      style:
                                      FontStyleConstraint.montserratRegular19(
                                          Colors.black87,
                                          fontWeight: FontWeight.w600)),
                                  WidgetSpace.verticalSpace(20),
                                  _ProductListWidget(size, newProduct),
                                ],
                              )),

                          ///List of products
                          WidgetSpace.verticalSpace(25),

                          ///Brand Banner
                          Image.asset(ImageConstraint.ourBrands),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  ///Categories widget
  categoriesWidget(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, RouteNameConstraint.categoriesScreen);
      },
      child: Container(
        height: 100,
        child: ListView.builder(
          physics: const BouncingScrollPhysics(),
          shrinkWrap: true,
          scrollDirection: Axis.horizontal,
          itemCount: productCategories.length,
          itemBuilder: (context, index) {
            return SizedBox(
                width: MediaQuery.of(context).size.width * 0.25,
                child: CategoryCard(
                    id: productCategories[index].id.toString(),
                    image: productCategories[index].image.toString(),
                    name: productCategories[index].name!));
          },
        ),
      ),
    );
  }

  ///Feature Product List Widget
  featuredProductWidget(Size size) {
    return Container(
      height: 240,
      child: ListView.builder(
        physics: const BouncingScrollPhysics(),
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemCount: newProduct.length,
        itemBuilder: (context, index) {
          getExistCartProduct(index);
          return Padding(
            padding: const EdgeInsets.only(top: 8, right: 17, bottom: 8),
            child: GestureDetector(
              onTap: () {
                // Navigator.pushNamed(
                //     context, RouteNameConstraint.productDetailsScreen,
                //     arguments: {"productId": "${newProduct[index].id}"});
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.black38),
                ),
                // height: size.height * 0.4,
                width: size.width * 0.4,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ///Product Image
                          AspectRatio(
                            aspectRatio: 16 / 9,
                            child: ViewImage(
                              url: newProduct[index].images![0].src.toString(),
                            ),
                          ),
                          WidgetSpace.verticalSpace(13),

                          ///Product name
                          Text(
                            newProduct[index].name.toString(),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: FontStyleConstraint.montserratRegular12(
                              AppColors.productName,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      WidgetSpace.verticalSpace(2),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ///Product Price
                          Text(
                            "\$${newProduct[index].price.toString()}",
                            style: FontStyleConstraint.GiloryRegular15(
                              AppColors.slideActiveColor,
                              FontWeight.w600,
                            ),
                          ),
                          WidgetSpace.verticalSpace(6),

                          ///Item Increment and Decrement
                          // Container(
                          //   height: 30,
                          //   width: size.width * 0.2,
                          //   decoration: BoxDecoration(
                          //     // borderRadius: BoxDecorationCustom.borderRadius6,
                          //     border: Border.all(color: AppColors.borderColor),
                          //   ),
                          //   child: Row(
                          //     mainAxisAlignment: MainAxisAlignment.spaceAround,
                          //     children: [
                          //       InkWell(
                          //         onTap: () {
                          //           setState(() {
                          //             if ((newProduct[index].productQuantity ??
                          //                 0) >
                          //                 0) {
                          //               setState(() {
                          //                 newProduct[index].productQuantity =
                          //                     (newProduct[index]
                          //                         .productQuantity ??
                          //                         0) -
                          //                         1;
                          //               });
                          //
                          //               if ((newProduct[index]
                          //                   .productQuantity ??
                          //                   0) ==
                          //                   0) {
                          //                 DatabaseManager.removeProductFromCart(
                          //                     int.parse(
                          //                         "${newProduct[index].id}"));
                          //               }
                          //             }
                          //           });
                          //         },
                          //         child: const Icon(
                          //           Icons.remove,
                          //           size: 15, //18
                          //         ),
                          //       ),
                          //       Container(
                          //         height: 27,
                          //         decoration: BoxDecoration(
                          //           border: Border.all(
                          //               color: AppColors.borderColor,
                          //               width: 0.6),
                          //         ),
                          //       ),
                          //       Padding(
                          //         padding: const EdgeInsets.only(
                          //             left: 6.0, right: 6),
                          //         child: Text(
                          //             "${newProduct[index].productQuantity}",
                          //             style:
                          //             FontStyleConstraint.poppinsSemiBold10(
                          //                 AppColors.blackColor)
                          //           // .copyWith(fontSize: 12),
                          //         ),
                          //       ),
                          //       Container(
                          //         height: 27,
                          //         decoration: BoxDecoration(
                          //           border: Border.all(
                          //               color: AppColors.borderColor,
                          //               width: 0.6),
                          //         ),
                          //       ),
                          //       InkWell(
                          //         onTap: () {
                          //           print(
                          //               "------------------------>${newProduct[index].id}");
                          //
                          //           for (int i = 0;
                          //           i < newProduct.length;
                          //           i++) {
                          //             if (newProduct[index].id ==
                          //                 newProduct[i].id) {
                          //               setState(() {
                          //                 int newQty = (newProduct[index]
                          //                     .productQuantity ??
                          //                     0) +
                          //                     1;
                          //                 newProduct[index].productQuantity =
                          //                     newQty;
                          //                 DatabaseManager.updateProductQuantity(
                          //                     newProduct[index].id ?? 0,
                          //                     newProduct[index]
                          //                         .productQuantity ??
                          //                         1);
                          //                 print(
                          //                     "------------------------>${newQty}");
                          //               });
                          //               break;
                          //             }
                          //           }
                          //         },
                          //         child: const Icon(
                          //           Icons.add,
                          //           size: 15, //18
                          //         ),
                          //       )
                          //     ],
                          //   ),
                          // ),
                          // WidgetSpace.verticalSpace(14),

                          ///Add to cart Button
                          ButtonUI(
                            onTap: () async {
                              if(getId() == "")
                                {
                                  showToastMessage(context: context, text: StringConstraint.pleaseLoginFirst);
                                }
                              else {
                                ProductDetail? productListRes =
                                await DatabaseManager.getProductById(
                                    newProduct[index].id!);
                                // print("ProductID------->${productDetail?.id}");
                                if (productListRes != null) {
                                  print(
                                      "ProductQTY------->${productListRes
                                          .productQuantity}");
                                  DatabaseManager.updateProductQuantity(
                                      newProduct[index].id!,
                                      (newProduct[index].productQuantity ?? 0) +
                                          1);
                                } else {
                                  DatabaseManager.addToCartProduct(
                                      newProduct[index]);
                                }
                              }
                            },
                            padding: EdgeInsets.all(4.8),
                            width: size.width * 0.32,
                            borderRadius: BorderRadius.circular(5),
                            buttonName: StringConstraint.addToCart,
                            textStyle: FontStyleConstraint.GiloryRegular12(
                              AppColors.whiteColor,
                              FontWeight.w600,
                            ),
                            buttonColor: AppColors.slideActiveColor,
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  ///Drawer
  buildDrawer() {
    return Drawer(
      child: SingleChildScrollView(
        physics: const ScrollPhysics(),
        child: Column(
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              padding: EdgeInsets.symmetric(vertical: 25, horizontal: 10),
              decoration: const BoxDecoration(
                color: AppColors.slideActiveColor,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 20,
                  ),
                  Text("Thomas",
                      style: FontStyleConstraint.montserratRegular19(
                          AppColors.whiteColor,
                          fontWeight: FontWeight.w600)),
                  Text(
                    "thomas@customer.com.au",
                    style: FontStyleConstraint.montserratRegular10(
                        AppColors.whiteColor,
                        fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            ListView(
              shrinkWrap: true,
              physics: const ScrollPhysics(),
              padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
              children: [
                ListTile(
                  // leading: Image.asset(ImageConstraint.engine,
                  //     color:
                  //     // selectedMenu == S.current.home
                  //     //     ? AppColors.primary
                  //     //     :
                  //     AppColors.slideActiveColor,
                  //     width: 10,
                  //     height: 10),
                  title: Transform(
                    transform: Matrix4.translationValues(-16, 0.0, 0.0),
                    child: Text("Home",
                        style: FontStyleConstraint.montserratRegular17(
                            AppColors.blackColor,
                            fontWeight: FontWeight.w400)
                      // style: AppStyles.normalTextTheme.copyWith(
                      //     color: selectedMenu == S.current.home
                      //         ? AppColors.black
                      //         : AppColors.hintColor,
                      //     fontSize: xxSmallFont),
                    ),
                  ),
                  onTap: () {
                    // setState(() {
                    //   selectedMenu = S.current.home;
                    // });
                    // _scaffoldKey.currentState?.closeDrawer();
                  },
                ),
                ListTile(
                  // leading: Image.asset(ImageConstraint.engine,
                  //     color:
                  //     // selectedMenu == S.current.home
                  //     //     ? AppColors.primary
                  //     //     :
                  //     AppColors.slideActiveColor,
                  //     width: 10,
                  //     height: 10),
                  title: Transform(
                    transform: Matrix4.translationValues(-16, 0.0, 0.0),
                    child: Text("Categories",
                        style: FontStyleConstraint.montserratRegular17(
                            AppColors.blackColor,
                            fontWeight: FontWeight.w400)
                      // style: AppStyles.normalTextTheme.copyWith(
                      //     color: selectedMenu == S.current.home
                      //         ? AppColors.black
                      //         : AppColors.hintColor,
                      //     fontSize: xxSmallFont),
                    ),
                  ),
                  onTap: () {
                    // setState(() {
                    //   selectedMenu = S.current.home;
                    // });
                    // _scaffoldKey.currentState?.closeDrawer();
                  },
                ),
                ListTile(
                  // leading: Image.asset(ImageConstraint.engine,
                  //     color:
                  //     // selectedMenu == S.current.home
                  //     //     ? AppColors.primary
                  //     //     :
                  //     AppColors.slideActiveColor,
                  //     width: 10,
                  //     height: 10),
                  title: Transform(
                    transform: Matrix4.translationValues(-16, 0.0, 0.0),
                    child: Text("My Orders",
                        style: FontStyleConstraint.montserratRegular17(
                            AppColors.blackColor,
                            fontWeight: FontWeight.w400)
                      // style: AppStyles.normalTextTheme.copyWith(
                      //     color: selectedMenu == S.current.home
                      //         ? AppColors.black
                      //         : AppColors.hintColor,
                      //     fontSize: xxSmallFont),
                    ),
                  ),
                  onTap: () {
                    // setState(() {
                    //   selectedMenu = S.current.home;
                    // });
                    // _scaffoldKey.currentState?.closeDrawer();
                  },
                ),
                ListTile(
                  // leading: Image.asset(ImageConstraint.engine,
                  //     color:
                  //     // selectedMenu == S.current.home
                  //     //     ? AppColors.primary
                  //     //     :
                  //     AppColors.slideActiveColor,
                  //     width: 10,
                  //     height: 10),
                  title: Transform(
                    transform: Matrix4.translationValues(-16, 0.0, 0.0),
                    child: Text("My Wishlist",
                        style: FontStyleConstraint.montserratRegular17(
                            AppColors.blackColor,
                            fontWeight: FontWeight.w400)
                      // style: AppStyles.normalTextTheme.copyWith(
                      //     color: selectedMenu == S.current.home
                      //         ? AppColors.black
                      //         : AppColors.hintColor,
                      //     fontSize: xxSmallFont),
                    ),
                  ),
                  onTap: () {
                    // setState(() {
                    //   selectedMenu = S.current.home;
                    // });
                    // _scaffoldKey.currentState?.closeDrawer();
                  },
                ),
                ListTile(
                  // leading: Image.asset(ImageConstraint.engine,
                  //     color:
                  //     // selectedMenu == S.current.home
                  //     //     ? AppColors.primary
                  //     //     :
                  //     AppColors.slideActiveColor,
                  //     width: 10,
                  //     height: 10),
                  title: Transform(
                    transform: Matrix4.translationValues(-16, 0.0, 0.0),
                    child: Text("Shipping",
                        style: FontStyleConstraint.montserratRegular17(
                            AppColors.blackColor,
                            fontWeight: FontWeight.w400)
                      // style: AppStyles.normalTextTheme.copyWith(
                      //     color: selectedMenu == S.current.home
                      //         ? AppColors.black
                      //         : AppColors.hintColor,
                      //     fontSize: xxSmallFont),
                    ),
                  ),
                  onTap: () {
                    // setState(() {
                    //   selectedMenu = S.current.home;
                    // });
                    // _scaffoldKey.currentState?.closeDrawer();
                  },
                ),
                ListTile(
                  // leading: Image.asset(ImageConstraint.engine,
                  //     color:
                  //     // selectedMenu == S.current.home
                  //     //     ? AppColors.primary
                  //     //     :
                  //     AppColors.slideActiveColor,
                  //     width: 10,
                  //     height: 10),
                  title: Transform(
                    transform: Matrix4.translationValues(-16, 0.0, 0.0),
                    child: Text("Privacy Policy",
                        style: FontStyleConstraint.montserratRegular17(
                            AppColors.blackColor,
                            fontWeight: FontWeight.w400)
                      // style: AppStyles.normalTextTheme.copyWith(
                      //     color: selectedMenu == S.current.home
                      //         ? AppColors.black
                      //         : AppColors.hintColor,
                      //     fontSize: xxSmallFont),
                    ),
                  ),
                  onTap: () {
                    // setState(() {
                    //   selectedMenu = S.current.home;
                    // });
                    // _scaffoldKey.currentState?.closeDrawer();
                  },
                ),
                ListTile(
                  // leading: Image.asset(ImageConstraint.engine,
                  //     color:
                  //     // selectedMenu == S.current.home
                  //     //     ? AppColors.primary
                  //     //     :
                  //     AppColors.slideActiveColor,
                  //     width: 10,
                  //     height: 10),
                  title: Transform(
                    transform: Matrix4.translationValues(-16, 0.0, 0.0),
                    child: Text("Terms & Conditions",
                        style: FontStyleConstraint.montserratRegular17(
                            AppColors.blackColor,
                            fontWeight: FontWeight.w400)
                      // style: AppStyles.normalTextTheme.copyWith(
                      //     color: selectedMenu == S.current.home
                      //         ? AppColors.black
                      //         : AppColors.hintColor,
                      //     fontSize: xxSmallFont),
                    ),
                  ),
                  onTap: () {
                    // setState(() {
                    //   selectedMenu = S.current.home;
                    // });
                    // _scaffoldKey.currentState?.closeDrawer();
                  },
                ),
                ListTile(
                  // leading: Image.asset(ImageConstraint.engine,
                  //     color:
                  //     // selectedMenu == S.current.home
                  //     //     ? AppColors.primary
                  //     //     :
                  //     AppColors.slideActiveColor,
                  //     width: 10,
                  //     height: 10),
                  title: Transform(
                    transform: Matrix4.translationValues(-16, 0.0, 0.0),
                    child: Text("FAQ'S",
                        style: FontStyleConstraint.montserratRegular17(
                            AppColors.blackColor,
                            fontWeight: FontWeight.w400)
                      // style: AppStyles.normalTextTheme.copyWith(
                      //     color: selectedMenu == S.current.home
                      //         ? AppColors.black
                      //         : AppColors.hintColor,
                      //     fontSize: xxSmallFont),
                    ),
                  ),
                  onTap: () {
                    // setState(() {
                    //   selectedMenu = S.current.home;
                    // });
                    // _scaffoldKey.currentState?.closeDrawer();
                  },
                ),
                ListTile(
                  // leading: Image.asset(ImageConstraint.engine,
                  //     color:
                  //     // selectedMenu == S.current.home
                  //     //     ? AppColors.primary
                  //     //     :
                  //     AppColors.slideActiveColor,
                  //     width: 10,
                  //     height: 10),
                  title: Transform(
                    transform: Matrix4.translationValues(-16, 0.0, 0.0),
                    child: Text("Logout",
                        style: FontStyleConstraint.montserratRegular17(
                            AppColors.blackColor,
                            fontWeight: FontWeight.w400)
                      // style: AppStyles.normalTextTheme.copyWith(
                      //     color: selectedMenu == S.current.home
                      //         ? AppColors.black
                      //         : AppColors.hintColor,
                      //     fontSize: xxSmallFont),
                    ),
                  ),
                  onTap: () {
                    // setState(() {
                    //   selectedMenu = S.current.home;
                    // });
                    // _scaffoldKey.currentState?.closeDrawer();
                  },
                ),

                // Align(
                //   alignment: Alignment.bottomCenter,
                //   child: Padding(
                //     padding: const EdgeInsets.all(24),
                //     child: Text("V1.0_1",
                //         style: AppStyles.normalTextTheme.copyWith(
                //             fontSize: 18, color: AppColors.hintColor)),
                //   ),
                // ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
