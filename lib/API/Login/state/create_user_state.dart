
import 'package:treak_and_trail/API/Login/entity/create_user_response.dart';

import '../../../Base/base_ui_state.dart';

class CreateUserState extends BaseUiState<CreateUserResponse> {
  CreateUserResponse? createUserResponse;

  CreateUserState();

  ///Loading State
  CreateUserState.loading() : super.loading();

  ///Completed State
  CreateUserState.completed(CreateUserResponse createUserResponse)
      : super.completed(data: createUserResponse);

  ///Error State
  CreateUserState.error(dynamic exception, {this.createUserResponse})
      : super.error(exception);
}
