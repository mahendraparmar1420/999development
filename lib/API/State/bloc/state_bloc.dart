/// File Name : state_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 24-Jan-2024
/// Purpose : State List Bloc

import 'package:rxdart/rxdart.dart';

import '../../../Base/base_bloc.dart';
import '../ds/state_ds.dart';
import '../state/state_state.dart';

class StateBloc extends BaseBloc {
  final _shopDs = StateDS();
  final shopState = PublishSubject<StateState>();

  void shopDs() {
    final result = _shopDs
        .stateDS()
        .map((data) => StateState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return StateState.error(error);
    }).startWith(StateState.loading());
    result.listen((event) {
      if (event.isError()) {
        shopState.add(StateState.error(event.error, stateResponse: event.data));
      } else {
        shopState.add(event);
      }
    });
  }

  @override
  void dispose() {
    shopState.close();
    super.dispose();
  }
}
