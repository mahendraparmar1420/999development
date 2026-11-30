

import '../../../base/base_ui_state.dart';
import 'addProductWishlist_response.dart';

class AddProductWishlistState extends BaseUiState<AddProductWishlistResponse?> {
  AddProductWishlistResponse? addProductWishlistResponse;

  AddProductWishlistState();

  /// Loading state
  AddProductWishlistState.loading() : super.loading();

  /// Completed state
  AddProductWishlistState.completed(AddProductWishlistResponse? response)
      : super.completed(data: response);

  /// Error state
  AddProductWishlistState.error(
      dynamic exception, {
        this.addProductWishlistResponse,
      }) : super.error(exception);
}
