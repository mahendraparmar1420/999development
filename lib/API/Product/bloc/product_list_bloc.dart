/// File Name : product_list_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 23-Dec-2023
/// Purpose : Product List Bloc

import 'package:rxdart/rxdart.dart';

import '../../../Base/base_bloc.dart';
import '../ds/product_list_ds.dart';
import '../entity/product_list_request.dart';
import '../state/product_list_state.dart';

class ProductListBloc extends BaseBloc {
  final _shopDs = ProductListDs();
  final shopState = PublishSubject<ProductListState>();

  void shopDs({required ProductListRequest productListRequest}) {
    final result = _shopDs
        .shopDs(productListRequest: productListRequest)
        .map((data) => ProductListState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return ProductListState.error(error);
    }).startWith(ProductListState.loading());
    result.listen((event) {
      if (event.isError()) {
        shopState.add(ProductListState.error(event.error, shopResponse: event.data));
      } else {
        shopState.add(event);
      }
    });
  }

  @override
  void dispose() {
    shopState.close();
    super.dispose();
  }
}
