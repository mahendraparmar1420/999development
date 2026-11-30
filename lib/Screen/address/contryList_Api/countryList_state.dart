import '../../../base/base_ui_state.dart';
import 'countryList_response.dart';

class CountyListState extends BaseUiState<List<CountyListResponse>> {
  List<CountyListResponse>? countyListResponse;

  CountyListState();

  /// Loading state
  CountyListState.loading() : super.loading();

  /// Completed state
  CountyListState.completed(List<CountyListResponse> response)
      : super.completed(data: response);

  /// Error state
  CountyListState.error(
      dynamic exception, {
        this.countyListResponse,
      }) : super.error(exception);
}
