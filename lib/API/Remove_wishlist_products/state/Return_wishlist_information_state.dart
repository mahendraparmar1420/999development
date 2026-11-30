import 'package:treak_and_trail/API/Remove_wishlist_products/entity/Return_wishlist_information_response.dart';
import 'package:treak_and_trail/Base/base_ui_state.dart';

class ReturnWishlistInformationState extends BaseUiState<ReturnWishlistInformationResponse>{
  ReturnWishlistInformationResponse? returnWishlistInformationResponse;
  ReturnWishlistInformationState();

  ///Loading State
  ReturnWishlistInformationState.loading():super.loading();

  ///Completed State
  ReturnWishlistInformationState.completed(ReturnWishlistInformationResponse returnWishlistInformationResponse):super.completed(data: returnWishlistInformationResponse);

  ///Error State
  ReturnWishlistInformationState.error(dynamic exception,{this.returnWishlistInformationResponse}):super.error(exception);
}