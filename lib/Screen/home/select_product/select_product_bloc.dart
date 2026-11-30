import 'package:rxdart/rxdart.dart';
import 'package:treak_and_trail/Screen/home/select_product/select_product_ds.dart';
import 'package:treak_and_trail/Screen/home/select_product/select_product_state.dart';
import '../../../../../base/base_bloc.dart';

class SelectedProductBloc extends BaseBloc {
  final _selectedProductDS = SelectedProductDs();

  final selectedProductState = PublishSubject<SelectedProductState>();

  void selectedProductDS(String slug) {
    final result = _selectedProductDS
        .selectedProductDS(slug)
        .map((data) => SelectedProductState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return SelectedProductState.error(error);
    }).startWith(SelectedProductState.loading());
    result.listen((event) {
      if (event.isError()) {
        selectedProductState.add(SelectedProductState.error(
          event.error,
          selectedProductResponse: event.data,
        ));
      } else {
        selectedProductState.add(event);
      }
    });
  }

  @override
  void dispose() {
    selectedProductState.close();
    super.dispose();
  }
}
