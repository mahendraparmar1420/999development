import 'package:rxdart/rxdart.dart';
import 'package:treak_and_trail/API/Profile/Customer/entity/update_customer_request.dart';
import 'package:treak_and_trail/Screen/profile/updateProfile_Api/updateProfile_ds.dart';
import 'package:treak_and_trail/Screen/profile/updateProfile_Api/updateProfile_response.dart';
import 'package:treak_and_trail/Screen/profile/updateProfile_Api/updateProfile_state.dart';
import '../../../../../base/base_bloc.dart';

class UpdateProfileBloc extends BaseBloc {
  final _UpdateProfileDS = UpdateProfileDs();

  final updateProfileState = PublishSubject<UpdateProfileState>();
  List<UpdateProfileResponse> relatedProducts = []; // Added relatedProducts list

  void UpdateProfileDS({required UpdateProfileRequest updateProfileRequest}) {
    final result = _UpdateProfileDS
        .updateProfileDS(updateProfileRequest: updateProfileRequest)
        .map((data) => UpdateProfileState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return UpdateProfileState.error(error);
    }).startWith(UpdateProfileState.loading());
    result.listen((event) {
      if (event.isError()) {
        updateProfileState.add(UpdateProfileState.error(
          event.error,
          updateProfileResponse: event.data,
        ));
      } else {
        updateProfileState.add(event);
      }
    });
  }

  @override
  void dispose() {
    updateProfileState.close();
    super.dispose();
  }
}
