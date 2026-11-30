import 'package:treak_and_trail/Base/base_ui_state.dart';

import '../entity/Remove_wishlist_product_response.dart';

class RemoveWishlistProductState extends BaseUiState<RemoveWishlistProductResponse>{
  RemoveWishlistProductResponse? removeWishlistProductResponse;

  RemoveWishlistProductState();

  ///Loading State
  RemoveWishlistProductState.loading():super.loading();

  ///Completed state
  RemoveWishlistProductState.completed(RemoveWishlistProductResponse removeWishlistProductResponse):super.completed(data: removeWishlistProductResponse);

  RemoveWishlistProductState.error(dynamic exception,{this.removeWishlistProductResponse}):super.error(exception);
}