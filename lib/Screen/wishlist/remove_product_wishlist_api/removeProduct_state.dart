

import 'package:treak_and_trail/Screen/wishlist/remove_product_wishlist_api/removeProduct_response.dart';

import '../../../base/base_ui_state.dart';

class RemoveProductWishlistState extends BaseUiState<RemoveProductWishlistResponse?> {
  RemoveProductWishlistResponse? removeProductWishlistResponse;

  RemoveProductWishlistState();

  /// Loading state
  RemoveProductWishlistState.loading() : super.loading();

  /// Completed state
  RemoveProductWishlistState.completed(RemoveProductWishlistResponse? response)
      : super.completed(data: response);

  /// Error state
  RemoveProductWishlistState.error(
      dynamic exception, {
        this.removeProductWishlistResponse,
      }) : super.error(exception);
}
