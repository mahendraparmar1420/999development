import 'package:treak_and_trail/API/Checkout/entity/get_payment_method_response.dart';
import 'package:treak_and_trail/Base/base_ui_state.dart';

import '../entity/selected_product_response.dart';

class GetProductState extends BaseUiState<List<SlectedProductResponse>>{
  List<SlectedProductResponse>? methodList;

  GetProductState();

  ///Loading state
  GetProductState.loading():super.loading();

  ///Completed State
  GetProductState.completed(List<SlectedProductResponse> dataList):super.completed(data: dataList);

  ///Error State
  GetProductState.error(dynamic exception,{this.methodList}):super.error(exception);
}