/// File Name : brand_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 23-Dec-2023
/// Purpose : Brand State

import '../../../Base/base_ui_state.dart';
import '../entity/brand_response.dart';

class BrandState extends BaseUiState<BrandListResponse> {
  BrandListResponse? brandListResponse;

  BrandState();

  ///Loading State
  BrandState.loading() : super.loading();

  ///Completed State
  BrandState.completed(BrandListResponse brandListResponse)
      : super.completed(data: brandListResponse);

  ///Error State
  BrandState.error(dynamic exception, {this.brandListResponse})
      : super.error(exception);
}
