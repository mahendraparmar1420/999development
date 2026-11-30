/// File Name : brand_bloc.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 23-Dec-2023
/// Purpose : Category Bloc

import 'package:rxdart/rxdart.dart';

import '../../../Base/base_bloc.dart';
import '../ds/category_ds.dart';
import '../state/category_state.dart';

class CategoryBloc extends BaseBloc {
  final _categoryDS = CategoryDS();
  final categoryState = PublishSubject<CategoryState>();

  void categoryDs() {
    final result = _categoryDS
        .categoryDs()
        .map((data) => CategoryState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return CategoryState.error(error);
    }).startWith(CategoryState.loading());
    result.listen((event) {
      if (event.isError()) {
        categoryState.add(
            CategoryState.error(event.error, categoryListResponse: event.data));
      } else {
        categoryState.add(event);
      }
    });
  }

  @override
  void dispose() {
    categoryState.close();
    super.dispose();
  }
}
