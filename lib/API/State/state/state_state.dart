import '../../../Base/base_ui_state.dart';
import '../entity/state_response.dart';

class StateState extends BaseUiState<StateResponse> {
  StateResponse? stateResponse;

  StateState();

  ///Loading State
  StateState.loading() : super.loading();

  ///Completed State
  StateState.completed(StateResponse stateResponse)
      : super.completed(data: stateResponse);

  ///Error State
  StateState.error(dynamic exception, {this.stateResponse})
      : super.error(exception);
}
