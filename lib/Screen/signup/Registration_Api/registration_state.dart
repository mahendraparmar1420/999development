

import 'package:treak_and_trail/Screen/order/orderDetails_api/orderdetail_response.dart';
import 'package:treak_and_trail/Screen/signup/Registration_Api/registration_response.dart';

import '../../../../base/base_ui_state.dart';

class SignUpState extends BaseUiState<SignUpResponse?> {
  SignUpResponse? signUpResponse;

  SignUpState();

  /// Loading state
  SignUpState.loading() : super.loading();

  /// Completed state
  SignUpState.completed(SignUpResponse? response)
      : super.completed(data: response);

  /// Error state
  SignUpState.error(
      dynamic exception, {
        this.signUpResponse,
      }) : super.error(exception);
}
