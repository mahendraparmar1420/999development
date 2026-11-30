import 'package:treak_and_trail/API/Checkout/entity/get_payment_method_response.dart';
import 'package:treak_and_trail/Base/base_ui_state.dart';

class GetPaymentMethodState extends BaseUiState<List<PaymentMethodNew>>{
  List<PaymentMethodNew>? methodList;

  GetPaymentMethodState();

  ///Loading state
  GetPaymentMethodState.loading():super.loading();

  ///Completed State
  GetPaymentMethodState.completed(List<PaymentMethodNew> dataList):super.completed(data: dataList);

  ///Error State
  GetPaymentMethodState.error(dynamic exception,{this.methodList}):super.error(exception);
}