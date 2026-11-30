import 'package:treak_and_trail/Base/base_ui_state.dart';
import 'package:treak_and_trail/Screen/order/Create_order/create_order_response.dart';
class  CreateOrderState extends BaseUiState<CreateOrderResponse>{

  CreateOrderState();

  CreateOrderResponse? createOrderResponse;


  ///Loading State
  CreateOrderState.loading():super.loading();

  ///Completed State
  CreateOrderState.completed(CreateOrderResponse createOrderResponse):super.completed(data: createOrderResponse);

  ///Error State
  CreateOrderState.error(dynamic exception,{this.createOrderResponse}):super.error(exception);
}