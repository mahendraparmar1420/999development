/// File Name : google_login_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 02-Jan-2024
/// Purpose : Google Login Bloc

import 'package:rxdart/rxdart.dart';

import '../../../Base/base_bloc.dart';
import '../ds/google_login_ds.dart';
import '../entity/google_login_request.dart';
import '../state/google_login_state.dart';

class GoogleLoginBloc extends BaseBloc {
  final _googleLoginDS = GoogleLoginDS();
  final googleLoginState = PublishSubject<GoogleLoginState>();

  void googleLoginDS({required GoogleRegisterRequest googleRegisterRequest}) {
    final result = _googleLoginDS
        .googleLoginDS(googleRegisterRequest: googleRegisterRequest)
        .map((data) => GoogleLoginState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return GoogleLoginState.error(error);
    }).startWith(GoogleLoginState.loading());
    result.listen((event) {
      if (event.isError()) {
        googleLoginState.add(GoogleLoginState.error(event.error,
            googleRegisterResponse: event.data));
      } else {
        googleLoginState.add(event);
      }
    });
  }

  @override
  void dispose() {
    googleLoginState.close();
    super.dispose();
  }
}
