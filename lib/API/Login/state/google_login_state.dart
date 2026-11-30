/// File Name : google_login_status.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 02-Jan-2024
/// Purpose : Google Login State

import '../../../Base/base_ui_state.dart';
import '../entity/google_login_response.dart';

class GoogleLoginState extends BaseUiState<GoogleRegisterResponse> {
  GoogleRegisterResponse? googleRegisterResponse;

  GoogleLoginState();

  ///Loading State
  GoogleLoginState.loading() : super.loading();

  ///Completed State
  GoogleLoginState.completed(GoogleRegisterResponse googleRegisterResponse)
      : super.completed(data: googleRegisterResponse);

  ///Error State
  GoogleLoginState.error(dynamic exception, {this.googleRegisterResponse})
      : super.error(exception);
}
