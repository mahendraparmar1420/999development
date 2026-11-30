import 'package:treak_and_trail/Screen/payment/paymentList_Api/paymentGatewayList_response.dart';

import '../../../base/base_ui_state.dart';

class PaymentMethodListState extends BaseUiState<List<PaymentMethodListResponse>> {
  List<PaymentMethodListResponse>? paymentMethodListResponse;

  PaymentMethodListState();

  /// Loading state
  PaymentMethodListState.loading() : super.loading();

  /// Completed state
  PaymentMethodListState.completed(List<PaymentMethodListResponse> response)
      : super.completed(data: response);

  /// Error state
  PaymentMethodListState.error(
      dynamic exception, {
        this.paymentMethodListResponse,
      }) : super.error(exception);
}
