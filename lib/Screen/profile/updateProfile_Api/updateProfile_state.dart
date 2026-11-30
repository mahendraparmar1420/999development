import '../../../../base/base_ui_state.dart';
import '../../../API/Profile/Customer/entity/update_customer_response.dart';

class UpdateProfileState extends BaseUiState<UpdateCustomerResponse?> {
  UpdateCustomerResponse? updateProfileResponse;

  UpdateProfileState();

  /// Loading state
  UpdateProfileState.loading() : super.loading();

  /// Completed state
  UpdateProfileState.completed(UpdateCustomerResponse? response)
      : super.completed(data: response);

  /// Error state
  UpdateProfileState.error(
    dynamic exception, {
    this.updateProfileResponse,
  }) : super.error(exception);
}
