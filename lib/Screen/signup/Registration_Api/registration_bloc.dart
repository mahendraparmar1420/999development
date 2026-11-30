import 'package:rxdart/rxdart.dart';
import 'package:treak_and_trail/Screen/order/orderDetails_api/orderdetail_ds.dart';
import 'package:treak_and_trail/Screen/order/orderDetails_api/orderdetail_state.dart';
import 'package:treak_and_trail/Screen/signup/Registration_Api/registration_ds.dart';
import 'package:treak_and_trail/Screen/signup/Registration_Api/registration_state.dart';
import '../../../../../base/base_bloc.dart';

class SignUpBloc extends BaseBloc {
  final _SignUpDS = SignUpDs();

  final signUpState = PublishSubject<SignUpState>();

  void SignUpDS(String email, String password) {
    final result = _SignUpDS
        .signUpDS(email,password)
        .map((data) => SignUpState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return SignUpState.error(error);
    }).startWith(SignUpState.loading());
    result.listen((event) {
      if (event.isError()) {
        signUpState.add(SignUpState.error(
          event.error,
          signUpResponse: event.data,
        ));
      } else {
        signUpState.add(event);
      }
    });
  }

  @override
  void dispose() {
    signUpState.close();
    super.dispose();
  }
}
