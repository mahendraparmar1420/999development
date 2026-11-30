import '../../../base/base_ui_state.dart';
import 'orderlist_response.dart';

class OrderListState extends BaseUiState<List<OrderListResponse>> {
  List<OrderListResponse>? orderListResponse;

  OrderListState();

  /// Loading state
  OrderListState.loading() : super.loading();

  /// Completed state
  OrderListState.completed(List<OrderListResponse> response)
      : super.completed(data: response);

  /// Error state
  OrderListState.error(
      dynamic exception, {
        this.orderListResponse,
      }) : super.error(exception);
}
