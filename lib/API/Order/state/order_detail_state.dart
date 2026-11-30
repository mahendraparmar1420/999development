import 'package:treak_and_trail/API/Order/entity/order_detail_response.dart';

import '../../../API/Order/entity/order_list_response.dart';
import '../../../Base/base_ui_state.dart';

class OrderDetailState extends BaseUiState<OrderDetailResponse> {
  OrderDetailResponse? orderDetailResponse;

  OrderDetailState();

  ///Loading State
  OrderDetailState.loading() : super.loading();

  ///Completed State
  OrderDetailState.completed(OrderDetailResponse orderDetailResponse)
      : super.completed(data: orderDetailResponse);

  ///Error State
  OrderDetailState.error(dynamic exception, {this.orderDetailResponse})
      : super.error(exception);
}
