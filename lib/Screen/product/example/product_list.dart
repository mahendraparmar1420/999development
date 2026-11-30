import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:treak_and_trail/API/Product/state/product_list_state.dart';
import 'package:treak_and_trail/Constraints/color_constraint.dart';

import '../../../API/Product/bloc/product_list_bloc.dart';
import '../../../API/Product/entity/product_list_request.dart';
import '../../../API/Product/entity/product_list_response.dart';
import '../../../Constraints/componet_constraint.dart';
import '../../../Constraints/route_constraint.dart';
import '../../../Constraints/string_constraint.dart';
import '../../../Utils/custom_loader.dart';
import '../../../Utils/product_ view.dart';
import '../../../Utils/product_view.dart';
import '../../NotifyListener/controller.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({Key? key}) : super(key: key);

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  ProductListBloc shopBloc = ProductListBloc();
  List<ProductDetail> shop = [];
  String categoryId = "";
  int page = 0;
  ScrollController scrollController = ScrollController();
  bool isLastData = false;
  ProductDetail productDetail=ProductDetail();

  /// Product Request
  ProductListRequest productListRequest = ProductListRequest();

  @override
  void initState() {
    categoryId = Provider.of<GetCategoryId>(context, listen: false).categoryId;
    Provider.of<GetCategoryId>(context, listen: false).changeCategoryId("");
    fetchNextPage();
    shopStateListener();
    scrollController.addListener(handleScrollingPost);
    super.initState();
  }

  void handleScrollingPost() {
    if (isLastData == false) {
      if ((scrollController.offset - 100) ==
          (scrollController.position.maxScrollExtent - 100)) {
        fetchNextPage();
      }
    }
  }

  shopStateListener() {
    shopBloc.shopState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.code == "200" && value.data!.productList!.isNotEmpty) {
          for (int i = 0; i < value.data!.productList!.length; i++) {
            if (shop.every(
                (element) => element.id != value.data!.productList![i].id)) {
              shop.add(value.data!.productList![i]);
            }
            setState(() {});
          }
        } else {
          isLastData = true;
          setState(() {});
        }
      }
      if (value.isError()) {
        showToastMessage(
            text: StringConstraint.somethingWentWrong, context: context);
        print("Error..........${value.error}");
      }
    });
  }

  fetchNextPage() {
    setState(() {
      productListRequest.search = "";
      productListRequest.order = "asc";
      productListRequest.orderby = "date";
      productListRequest.status = "publish";
      productListRequest.include = [];
      productListRequest.page = page;
      productListRequest.perPage = 10;
      productListRequest.category = categoryId;
      page++;
      productListRequest.page = page;
      shopBloc.shopDs(productListRequest: productListRequest);
    });
  }

  @override
  void dispose() {
    Provider.of<GetCategoryId>(context, listen: false).changeCategoryId("");
    super.dispose();
  }

  /// Stream Builder
  Widget _ProductListWidget(Size size) =>
      StreamBuilder<ProductListState>(
        stream: shopBloc.shopState,
        builder: (context, snapshot) {
          if (snapshot.data?.isLoading() ?? false) {
            return shop.isEmpty
                ?  Center(child: CustomLoaderOld(size:size.width * 0.2))
                : ProductListWidget();
          }
          if (snapshot.data?.isCompleted() ?? false) {
            // Use the actual productList data to build the UI
            return ProductListWidget();
          }
          if (snapshot.data?.isError() ?? false) {
            // Handle error state if needed
            return const Text('Error occurred!');
          }
          return const Text('Loading...');
        },
      );

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      body: SafeArea(
          child: Column(
        children: [buildFirstAppBar(), _ProductListWidget(size)],
      )),
    );
  }

  Padding buildFirstAppBar() {
    Size size = MediaQuery.of(context).size;
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Icon(Icons.menu, size: 30),
          Image.asset("assets/images/999logo_m_300x.png",
              height: size.width * 0.07),
          InkWell(
            onTap: () {},
            child: InkWell(
              onTap: () {
                setState(() {
                  // showFirstAppBar = false;
                });
              },
              child: const Padding(
                padding: EdgeInsets.only(right: 3),
                child: ImageIcon(
                  AssetImage("assets/images/search.png"),
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // AppBar buildSecondAppBar() {
  //   return AppBar(
  //     iconTheme: IconThemeData(color: AppColors.slideActiveColor),
  //     backgroundColor: Colors.white,
  //     leading: IconButton(
  //       icon:
  //           Icon(Icons.arrow_back_outlined, color: AppColors.slideActiveColor),
  //       onPressed: () {
  //         setState(() {
  //           showFirstAppBar = true;
  //           productListBloc.ProductListDS("");
  //         });
  //       },
  //     ),
  //     title: TextFormField(
  //       controller: searchController,
  //       decoration: InputDecoration(
  //         hintText: 'Search...',
  //         border: InputBorder.none,
  //       ),
  //     ),
  //     actions: [
  //       IconButton(
  //         icon: Icon(Icons.search, color: AppColors.slideActiveColor),
  //         onPressed: () {
  //           // searchController.clear();
  //           var search = searchController.text;
  //           productListBloc.ProductListDS(searchController.text);
  //         },
  //       ),
  //     ],
  //   );
  // }

  ///main Widget
  ProductListWidget() {
    return Expanded(
      child: SingleChildScrollView(
        controller: scrollController,
        physics: const ClampingScrollPhysics(),
        child: Column(
          children: [
            GridView.builder(
              itemCount: shop.length,
              physics: const BouncingScrollPhysics(),
              shrinkWrap: true,
              gridDelegate:  const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 192,
                mainAxisExtent: 200,
                crossAxisSpacing: 10.0,
                mainAxisSpacing: 10.0,

              ),
              itemBuilder: (BuildContext context, int subIndex) {
                return Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: InkWell(
                    onTap: () {
                      Navigator.pushNamed(
                          context, RouteNameConstraint.productDetailsScreen,
                          arguments: {
                            "productId": "${shop[subIndex].id ?? ""}",
                            "relatedIds": shop[subIndex].relatedIds
                          });
                    },
                    child: ProductCard(
                      productImage: shop[subIndex].images![0].src.toString(),
                      productTitle: shop[subIndex].name!,
                      productPrice: shop[subIndex].price!,
                      productDetail: shop[subIndex],
                       )
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
