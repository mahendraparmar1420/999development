
import 'package:treak_and_trail/Screen/home/select_product/select_product_response.dart';

import '../../../base/base_ui_state.dart';

class SelectedProductState extends BaseUiState<List<SelectedProductResponse>> {
  List<SelectedProductResponse>? selectedProductResponse;

  SelectedProductState();

  /// Loading state
  SelectedProductState.loading() : super.loading();

  /// Completed state
  SelectedProductState.completed(List<SelectedProductResponse> response)
      : super.completed(data: response);

  /// Error state
  SelectedProductState.error(
      dynamic exception, {
        this.selectedProductResponse,
      }) : super.error(exception);
}
