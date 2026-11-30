import '../../../../base/base_ui_state.dart';
import '../Login_Api/login_response.dart';

class GoogleLoginState extends BaseUiState<UserData?> {
  UserData? signInResponse;

  GoogleLoginState();

  /// Loading state
  GoogleLoginState.loading() : super.loading();

  /// Completed state
  GoogleLoginState.completed(UserData? response)
      : super.completed(data: response);

  /// Error state
  GoogleLoginState.error(
      dynamic exception, {
        this.signInResponse,
      }) : super.error(exception);
}
