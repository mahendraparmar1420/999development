import '../../../Base/base_ui_state.dart';
import '../entity/order_create_response.dart';

class OrderCreateState extends BaseUiState<OrderCreateResponse> {
  OrderCreateResponse? orderCreateResponse;

  OrderCreateState();

  ///Loading State
  OrderCreateState.loading() : super.loading();

  ///Completed State
  OrderCreateState.completed(OrderCreateResponse orderCreateResponse)
      : super.completed(data: orderCreateResponse);

  ///Error State
  OrderCreateState.error(dynamic exception, {this.orderCreateResponse})
      : super.error(exception);
}
