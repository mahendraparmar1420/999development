import '../../../base/base_ui_state.dart';
import '../entity/couponsList_response.dart';

class CouponsListState extends BaseUiState<List<CouponsListResponse>> {
  List<CouponsListResponse>? couponsListResponse;

  CouponsListState();

  /// Loading state
  CouponsListState.loading() : super.loading();

  /// Completed state
  CouponsListState.completed(List<CouponsListResponse> response)
      : super.completed(data: response);

  /// Error state
  CouponsListState.error(
      dynamic exception, {
        this.couponsListResponse,
      }) : super.error(exception);
}
