
import '../../../base/base_bloc.dart';
import 'addProductWishlist_ds.dart';
import 'addProductWishlist_state.dart';
import 'package:rxdart/rxdart.dart';


class AddProductWishlistBloc extends BaseBloc {
  final _AddProductWishlistDS = AddProductWishlistDs();

  final addProductWishlistState = PublishSubject<AddProductWishlistState>();

  void AddProductWishlistDS(String productId) {
    final result = _AddProductWishlistDS
        .addProductWishlistDS(productId)
        .map((data) => AddProductWishlistState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return AddProductWishlistState.error(error);
    }).startWith(AddProductWishlistState.loading());
    result.listen((event) {
      if (event.isError()) {
        addProductWishlistState.add(AddProductWishlistState.error(
          event.error,
          addProductWishlistResponse: event.data,
        ));
      } else {
        addProductWishlistState.add(event);
      }
    });
  }

  @override
  void dispose() {
    addProductWishlistState.close();
    super.dispose();
  }
}
