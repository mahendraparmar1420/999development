import 'package:rxdart/rxdart.dart';
import 'package:treak_and_trail/Screen/order/orderDetails_api/orderdetail_ds.dart';
import 'package:treak_and_trail/Screen/order/orderDetails_api/orderdetail_state.dart';
import '../../../../../base/base_bloc.dart';
import 'login_ds.dart';
import 'login_state.dart';

class SignInBloc extends BaseBloc {
  final _SignInDS = SignInDs();

  final signInState = PublishSubject<SignInState>();

  void SignInDS(String email,String password ) {
    final result = _SignInDS
        .signInDS(email,password)
        .map((data) => SignInState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return SignInState.error(error);
    }).startWith(SignInState.loading());
    result.listen((event) {
      if (event.isError()) {
        signInState.add(SignInState.error(
          event.error,
          signInResponse: event.data,
        ));
      } else {
        signInState.add(event);
      }
    });
  }

  @override
  void dispose() {
    signInState.close();
    super.dispose();
  }
}
