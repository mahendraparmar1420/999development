import 'package:treak_and_trail/Base/base_ui_state.dart';

import '../entity/Get_customer_response.dart';

class GetCustomerState extends BaseUiState{
  GetCustomerResponse? getCustomerResponse;

  GetCustomerState();

  ///Loading State
  GetCustomerState.loading():super.loading();

  ///Completed State
  GetCustomerState.completed(GetCustomerResponse getCustomerResponse):super.completed(data: getCustomerResponse);

  ///Error State
  GetCustomerState.error(dynamic exception,{this.getCustomerResponse}):super.error(exception);
}