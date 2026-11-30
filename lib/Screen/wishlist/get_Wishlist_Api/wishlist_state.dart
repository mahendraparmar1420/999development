import 'package:treak_and_trail/Screen/wishlist/get_Wishlist_Api/wishlist_response.dart';

import '../../../base/base_ui_state.dart';

class WishlistState extends BaseUiState<List<WishlistResponse>> {
  List<WishlistResponse>? wishlistResponse;

  WishlistState();

  /// Loading state
  WishlistState.loading() : super.loading();

  /// Completed state
  WishlistState.completed(List<WishlistResponse> response)
      : super.completed(data: response);

  /// Error state
  WishlistState.error(
      dynamic exception, {
        this.wishlistResponse,
      }) : super.error(exception);
}
