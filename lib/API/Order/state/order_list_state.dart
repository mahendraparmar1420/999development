/// File Name : order_list_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 23-Dec-2023
/// Purpose : Order List Bloc
import '../../../API/Order/entity/order_list_response.dart';
import '../../../Base/base_ui_state.dart';

class OrderListState extends BaseUiState<OrderListResponse> {
  OrderListResponse? orderListResponse;

  OrderListState();

  ///Loading State
  OrderListState.loading() : super.loading();

  ///Completed State
  OrderListState.completed(OrderListResponse orderListResponse)
      : super.completed(data: orderListResponse);

  ///Error State
  OrderListState.error(dynamic exception, {this.orderListResponse})
      : super.error(exception);
}
