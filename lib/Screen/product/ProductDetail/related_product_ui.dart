import 'package:flutter/material.dart';

import '../../../API/Product/bloc/product_list_bloc.dart';
import '../../../API/Product/entity/product_list_request.dart';
import '../../../API/Product/entity/product_list_response.dart';
import '../../../Constraints/componet_constraint.dart';
import '../../../Constraints/string_constraint.dart';
import '../../../Utils/product_ view.dart';
import '../../../Utils/product_view.dart';
import '../../../data/local/database_manager.dart';

class RelatedProductUI extends StatefulWidget {
  const RelatedProductUI({super.key, required this.relatedIds});

  final List<int> relatedIds;

  @override
  State<RelatedProductUI> createState() => _RelatedProductUIState();
}

class _RelatedProductUIState extends State<RelatedProductUI> {
  ProductListBloc shopBloc = ProductListBloc();
  List<ProductDetail> shop = [];
  ProductDetail productDetail=ProductDetail();

  /// Product Request
  ProductListRequest productListRequest = ProductListRequest();

  @override
  void initState() {
    productListRequest.search = "";
    productListRequest.order = "asc";
    productListRequest.orderby = "popularity";
    productListRequest.status = "publish";
    productListRequest.page = 1;
    productListRequest.perPage = 5;
    productListRequest.include = widget.relatedIds;
    shopBloc.shopDs(productListRequest: productListRequest);
    shopStateListener();
    super.initState();
  }

  shopStateListener() {
    shopBloc.shopState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.code == "200") {
          shop = value.data!.productList!;
        }
        setState(() {});
      }
      if (value.isError()) {
        showToastMessage(
            text: StringConstraint.somethingWentWrong, context: context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return GridView.builder(
      itemCount: shop.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 192,
        mainAxisExtent: 200,
        crossAxisSpacing: 10.0,
        mainAxisSpacing: 10.0,
      ),
      itemBuilder: (BuildContext context, int index) {
        return  ProductCard(
          productImage: shop[index].images![0].src.toString(),
          productTitle: shop[index].name!,
          productPrice: shop[index].price!,
          productDetail: shop[index],

            );
      },
    );
  }
}
