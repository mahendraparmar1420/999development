import 'package:flutter/material.dart';
import 'package:treak_and_trail/API/Product/bloc/product_list_bloc.dart';
import 'package:treak_and_trail/API/Product/entity/product_list_request.dart';
import 'package:treak_and_trail/API/Product/entity/product_list_response.dart';
import 'package:treak_and_trail/API/Product/state/product_list_state.dart';
import 'package:treak_and_trail/Utils/app_utils.dart';

import '../../Constraints/color_constraint.dart';
import '../../Constraints/string_constraint.dart';
import '../../Utils/custom_loader.dart';
import '../../Utils/product_ view.dart';
import '../../Utils/product_view.dart';
import '../../data/local/database_manager.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  TextEditingController searchController = TextEditingController();
  List<String> image = [
    "dsdsd",
    "dsdsd",
    "dsdsd",
  ];
  List<String> mockProducts = [
    "Product 1",
    "Product 2",
    "Product 3",
    // Add more mock products as needed
  ];

  void initState() {
    // TODO: implement initState
    // print("nameeeeeeeeeeeeeeeeeee------>${productList[0].name.toString()}");
    getAll();
    super.initState();
  }

  ProductListBloc productListBloc = ProductListBloc();
  List<ProductDetail> productList = [];
  ProductDetail productDetail=ProductDetail();

  getAll() {
    productListBloc.shopDs(
        productListRequest: ProductListRequest(
          include: [],
            order: "asc",
            page: 1,
            perPage: 20,
            orderby: "date",
            status: "publish",
            search: searchController.text));
    productListViewListener();
  }

  /// Product List Listener
  productListViewListener() {
    productListBloc.shopState.listen((value) async {
      if (value.isCompleted()) {
        setState(() {
          productList = value.data!.productList!;
        });
        if (value.isError()) {
          StringConstraint.somethingWrong.showToast(context);
        }
      }
    });
  }

  /// Stream Builder
  Widget _ProductListWidget(Size size, List<ProductDetail> productList) =>
      StreamBuilder<ProductListState>(
        stream: productListBloc.shopState,
        builder: (context, snapshot) {
          if (snapshot.data?.isLoading() ?? false) {
            return Padding(
              padding: const EdgeInsets.only(top: 250),
              child: CustomLoaderOld(size: size.width * 0.2),
            );
          }
          if (snapshot.data?.isCompleted() ?? false) {
            // Use the actual productList data to build the UI
            return buildPadding(productList);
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
      appBar: AppBar(
        iconTheme: const IconThemeData(color: AppColors.slideActiveColor),
        backgroundColor: Colors.white,
        title: Container(
          child: TextFormField(
            controller: searchController,
            onFieldSubmitted: (value) {
              if (searchController.text.isNotEmpty) {
                setState(() {
                  image = mockProducts
                      .where((product) =>
                          product.toLowerCase().contains(value.toLowerCase()))
                      .toList();
                });
              } else {
                setState(() {
                  image = [];
                });
              }
            },
            decoration: const InputDecoration(
              hintText: 'Search...',
              border: InputBorder.none,
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.clear, color: AppColors.slideActiveColor),
            onPressed: () {
              searchController.clear();
              setState(() {
                image = [];
              });
            },
          ),
        ],
      ),
      body: _ProductListWidget(size, productList),
    );
  }

  buildPadding(List<ProductDetail> productList) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: productList.isNotEmpty
          ? GridView.builder(
              itemCount: productList.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 192,
          mainAxisExtent: 200,
          crossAxisSpacing: 10.0,
          mainAxisSpacing: 10.0,
        ),
              itemBuilder: (BuildContext context, int subIndex) {
                return ProductCard(
                  productImage: productList[subIndex].images![0].src.toString(),
                  productTitle: productList[subIndex].name.toString(),
                  productPrice: productList[subIndex].price.toString(),
                  productDetail: productList[subIndex],
                    );
              },
            )
          : const Center(child: Text("Please search for your product")),
    );
  }
}
