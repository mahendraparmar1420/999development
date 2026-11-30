


import '../../../../base/base_ui_state.dart';
import 'login_response.dart';

class SignInState extends BaseUiState<UserData?> {
  UserData? signInResponse;

  SignInState();

  /// Loading state
  SignInState.loading() : super.loading();

  /// Completed state
  SignInState.completed(UserData? response)
      : super.completed(data: response);

  /// Error state
  SignInState.error(
      dynamic exception, {
        this.signInResponse,
      }) : super.error(exception);
}
