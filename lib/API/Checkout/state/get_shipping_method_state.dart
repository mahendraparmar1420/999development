import 'package:treak_and_trail/Base/base_ui_state.dart';

import '../entity/get_shipping_method_response.dart';

class GetShippingMethodState extends BaseUiState<GetShippingMethodResponse>{
  GetShippingMethodResponse? getShippingMethodResponse;

  GetShippingMethodState();

  ///Loading State
  GetShippingMethodState.loading():super.loading();

  ///Completed State
  GetShippingMethodState.completed(GetShippingMethodResponse getShippingMethodResponse):super.completed(data: getShippingMethodResponse);

  ///Error State
  GetShippingMethodState.error(dynamic exception,{this.getShippingMethodResponse}):super.error(exception);
}