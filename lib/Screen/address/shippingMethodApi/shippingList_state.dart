import 'package:treak_and_trail/Screen/address/shippingMethodApi/shippingList_response.dart';

import '../../../base/base_ui_state.dart';

class ShippingListState extends BaseUiState<List<ShippingListResponse>> {
  List<ShippingListResponse>? shippingListResponse;

  ShippingListState();

  /// Loading state
  ShippingListState.loading() : super.loading();

  /// Completed state
  ShippingListState.completed(List<ShippingListResponse> response)
      : super.completed(data: response);

  /// Error state
  ShippingListState.error(
      dynamic exception, {
        this.shippingListResponse,
      }) : super.error(exception);
}
