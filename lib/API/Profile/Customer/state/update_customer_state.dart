import 'package:treak_and_trail/Base/base_ui_state.dart';

import '../entity/update_customer_response.dart';

class UpdateCustomerState extends BaseUiState{
  UpdateCustomerResponse? updateCustomerResponse;

  UpdateCustomerState();

  ///Loading State
  UpdateCustomerState.loading():super.loading();

  ///Completed State
  UpdateCustomerState.completed(UpdateCustomerResponse updateCustomerResponse):super.completed(data: updateCustomerResponse);

  ///Error State
  UpdateCustomerState.error(dynamic exception,{this.updateCustomerResponse}):super.error(exception);
}