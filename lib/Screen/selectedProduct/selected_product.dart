import 'package:flutter/material.dart';
import 'package:treak_and_trail/API/Product/entity/product_list_response.dart';
import 'package:treak_and_trail/API/Select%20Product/bloc/selected_product_bloc.dart';
import 'package:treak_and_trail/API/Select%20Product/state/selected_product_state.dart';
import 'package:treak_and_trail/Constraints/color_constraint.dart';
import '../../../Utils/product_ view.dart';
import '../../API/Select Product/entity/selected_product_response.dart';
import '../../Constraints/componet_constraint.dart';
import '../../Constraints/route_constraint.dart';
import '../../Constraints/string_constraint.dart';
import '../../Utils/app_bar_widget.dart';
import '../../Utils/custom_loader.dart';

class SelectedProductListScreen extends StatefulWidget {
  final String slug;
   SelectedProductListScreen( this.slug,{Key? key}) : super(key: key);

  @override
  State<SelectedProductListScreen> createState() => _SelectedProductListScreenState();
}

class _SelectedProductListScreenState extends State<SelectedProductListScreen> {
  // ProductListBloc shopBloc = ProductListBloc();
  // List<ProductDetail> shop = [];
  // String categoryId = "";
  // int page = 0;
  // ScrollController scrollController = ScrollController();
  // bool isLastData = false;
  // ProductDetail productDetail=ProductDetail();
  GetProductBloc getProductBloc = GetProductBloc();
  List<SlectedProductResponse> productList = [];

  /// Product Request
  // ProductListRequest productListRequest = ProductListRequest();

  @override
  void initState() {
    getProductBloc.getProductDs(widget.slug);
    shopStateListener();
    print("slug name ----->${widget.slug}");

    super.initState();
  }

  // void handleScrollingPost() {
  //   if (isLastData == false) {
  //     if ((scrollController.offset - 100) ==
  //         (scrollController.position.maxScrollExtent - 100)) {
  //       fetchNextPage();
  //     }
  //   }
  // }

  shopStateListener() {
    // getProductBloc.getProductState.listen((value) async {
    //   if (value.isCompleted()) {
    //
    //   }
    //   if (value.isError()) {
    //     showToastMessage(
    //         text: StringConstraint.somethingWentWrong, context: context);
    //     print("Error..........${value.error}");
    //   }
    // });
    getProductBloc.getProductState.listen((value) async {
      print("Data...............$productList");
      if (value.isCompleted()) {
        productList = value.data!;
        if (value.isError()) {
          showToastMessage(
              text: StringConstraint.somethingWentWrong, context: context);
          print("Error..........${value.error}");
        }
      }
    });

  }

  // fetchNextPage() {
  //   setState(() {
  //     productListRequest.search = "";
  //     productListRequest.order = "asc";
  //     productListRequest.orderby = "date";
  //     productListRequest.status = "publish";
  //     productListRequest.include = [];
  //     productListRequest.page = page;
  //     productListRequest.perPage = 10;
  //     productListRequest.category = categoryId;
  //     page++;
  //     productListRequest.page = page;
  //     shopBloc.shopDs(productListRequest: productListRequest);
  //   });
  // }

  // @override
  // void dispose() {
  //   Provider.of<GetCategoryId>(context, listen: false).changeCategoryId("");
  //   super.dispose();
  // }

  /// Stream Builder
  Widget _ProductListWidget(Size size) =>
      StreamBuilder<GetProductState>(
        stream: getProductBloc.getProductState,
        builder: (context, snapshot) {
          if (snapshot.data?.isLoading() ?? false) {
            return productList.isEmpty
                ?  Center(child: CustomLoaderOld(size:size.width * 0.2))
                : ProductListWidget(size);
          }
          if (snapshot.data?.isCompleted() ?? false) {
            // Use the actual productList data to build the UI
            return ProductListWidget(size);
          }
          if (snapshot.data?.isError() ?? false) {
            // Handle error state if needed
            return Text('Error occurred!');
          }
          return Text('Loading...');
        },
      );

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      body: SafeArea(
          child: Column(
            children: [ AppBarWidget(
            appName: "Selected Product",
            icon: Icons.arrow_back,
            onTap: () {
              Navigator.pop(context);
            },
          ),_ProductListWidget(size)],
          )),
    );
  }

  ///main Widget
  ProductListWidget(Size size) {
    return Expanded(
      child: SingleChildScrollView(
        physics: ClampingScrollPhysics(),
        child: Column(
          children: [
            GridView.builder(
              itemCount: productList.length,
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
                              "productId": "${productList[subIndex].iD}"
                            });
                      },
                      child: ProductCard(
                        productImage: productList[subIndex].image??"",
                        productTitle: productList[subIndex].title??"",
                        productPrice: "\$${productList[subIndex].price??""}",
                        productDetail: ProductDetail(id: productList[subIndex].iD,name: productList[subIndex].title,productImage: productList[subIndex].image,price: productList[subIndex].price,description: productList[subIndex].price),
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
