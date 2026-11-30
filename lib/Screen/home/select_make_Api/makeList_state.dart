import '../../../base/base_ui_state.dart';
import 'makeList_response.dart';

class MakeListState extends BaseUiState<List<MakeListResponse>> {
  List<MakeListResponse>? makeListResponse;

  MakeListState();

  /// Loading state
  MakeListState.loading() : super.loading();

  /// Completed state
  MakeListState.completed(List<MakeListResponse> response)
      : super.completed(data: response);

  /// Error state
  MakeListState.error(
      dynamic exception, {
        this.makeListResponse,
      }) : super.error(exception);
}
