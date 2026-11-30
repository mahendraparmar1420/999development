/// File Name : product_list_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 23-Dec-2023
/// Purpose : Product List Bloc
import '../../../Base/base_ui_state.dart';
import '../entity/product_list_response.dart';

class ProductListState extends BaseUiState<ProductDetailList> {
  ProductDetailList? shopResponse;

  ProductListState();

  ///Loading State
  ProductListState.loading() : super.loading();

  ///Completed State
  ProductListState.completed(ProductDetailList shopResponse)
      : super.completed(data: shopResponse);

  ///Error State
  ProductListState.error(dynamic exception, {this.shopResponse})
      : super.error(exception);
}
