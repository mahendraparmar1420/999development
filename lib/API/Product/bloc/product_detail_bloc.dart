/// File Name : product_detail_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 23-Dec-2023
/// Purpose : Product Detail Bloc

import 'package:rxdart/rxdart.dart';

import '../../../API/Product/ds/product_detail_ds.dart';
import '../../../Base/base_bloc.dart';
import '../state/product_detail_state.dart';

class ProductDetailBloc extends BaseBloc {
  final _productDetailDS = ProductDetailDS();
  final productState = PublishSubject<ProductDetailState>();

  void shopDs({required String id}) {
    final result = _productDetailDS
        .shopDs(id: id)
        .map((data) => ProductDetailState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return ProductDetailState.error(error);
    }).startWith(ProductDetailState.loading());
    result.listen((event) {
      if (event.isError()) {
        productState.add(ProductDetailState.error(event.error,
            productDetailResponse: event.data));
      } else {
        productState.add(event);
      }
    });
  }

  @override
  void dispose() {
    productState.close();
    super.dispose();
  }
}
