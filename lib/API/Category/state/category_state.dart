/// File Name : brand_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 23-Dec-2023
/// Purpose : Category State

import '../../../Base/base_ui_state.dart';
import '../entity/category_response.dart';

/// File Name : brand_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 23-Dec-2023
/// Purpose : Category State

class CategoryState extends BaseUiState<CategoryListResponse> {
  CategoryListResponse? categoryListResponse;

  CategoryState();

  ///Loading State
  CategoryState.loading() : super.loading();

  ///Completed State
  CategoryState.completed(CategoryListResponse categoryListResponse)
      : super.completed(data: categoryListResponse);

  ///Error State
  CategoryState.error(dynamic exception, {this.categoryListResponse})
      : super.error(exception);
}
