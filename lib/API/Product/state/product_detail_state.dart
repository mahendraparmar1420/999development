/// File Name : product_detail_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 23-Dec-2023
/// Purpose : Product List Bloc
import '../../../Base/base_ui_state.dart';
import '../entity/product_detail_response.dart';

class ProductDetailState extends BaseUiState<ProductDetailResponse> {
  ProductDetailResponse? productDetailResponse;

  ProductDetailState();

  ///Loading State
  ProductDetailState.loading() : super.loading();

  ///Completed State
  ProductDetailState.completed(ProductDetailResponse shopResponse)
      : super.completed(data: shopResponse);

  ///Error State
  ProductDetailState.error(dynamic exception, {this.productDetailResponse})
      : super.error(exception);
}
