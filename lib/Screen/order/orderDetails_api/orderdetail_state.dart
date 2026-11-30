

import 'package:treak_and_trail/Screen/order/orderDetails_api/orderdetail_response.dart';

import '../../../../base/base_ui_state.dart';

class OrderDetailState extends BaseUiState<OrderDetailsResponse?> {
  OrderDetailsResponse? orderDetailsResponse;

  OrderDetailState();

  /// Loading state
  OrderDetailState.loading() : super.loading();

  /// Completed state
  OrderDetailState.completed(OrderDetailsResponse? response)
      : super.completed(data: response);

  /// Error state
  OrderDetailState.error(
      dynamic exception, {
        this.orderDetailsResponse,
      }) : super.error(exception);
}
