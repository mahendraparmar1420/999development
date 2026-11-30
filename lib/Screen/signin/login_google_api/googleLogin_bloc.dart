import 'package:rxdart/rxdart.dart';
import '../../../../../base/base_bloc.dart';
import 'googleLogin_ds.dart';
import 'googleLogin_state.dart';

class GoogleLoginBloc extends BaseBloc {
  final _GoogleLoginDS = GoogleLoginDs();

  final googleLoginState = PublishSubject<GoogleLoginState>();

  void googleLoginDS(String token) {
    final result = _GoogleLoginDS
        .googleLoginDS(token)
        .map((data) => GoogleLoginState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return GoogleLoginState.error(error);
    }).startWith(GoogleLoginState.loading());
    result.listen((event) {
      if (event.isError()) {
        googleLoginState.add(GoogleLoginState.error(
          event.error,
          signInResponse: event.data,
        ));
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
