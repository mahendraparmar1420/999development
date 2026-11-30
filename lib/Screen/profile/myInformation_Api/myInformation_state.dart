




import '../../../base/base_ui_state.dart';
import '../updateProfile_Api/updateProfile_response.dart';

class MyInformationState extends BaseUiState<UpdateProfileResponse?> {
  UpdateProfileResponse? updateProfileResponse;

  MyInformationState();

  /// Loading state
  MyInformationState.loading() : super.loading();

  /// Completed state
  MyInformationState.completed(UpdateProfileResponse? response)
      : super.completed(data: response);

  /// Error state
  MyInformationState.error(
      dynamic exception, {
        this.updateProfileResponse,
      }) : super.error(exception);
}
