
import 'package:treak_and_trail/Screen/wishlist/remove_product_wishlist_api/removeProduct_ds.dart';
import 'package:treak_and_trail/Screen/wishlist/remove_product_wishlist_api/removeProduct_state.dart';

import '../../../base/base_bloc.dart';
import 'package:rxdart/rxdart.dart';


class RemoveProductWishlistBloc extends BaseBloc {
  final _RemoveProductWishlistDS = RemoveProductWishlistDs();

  final removeProductWishlistState = PublishSubject<RemoveProductWishlistState>();

  void RemoveProductWishlistDS() {
    final result = _RemoveProductWishlistDS
        .removeProductWishlistDS()
        .map((data) => RemoveProductWishlistState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return RemoveProductWishlistState.error(error);
    }).startWith(RemoveProductWishlistState.loading());
    result.listen((event) {
      if (event.isError()) {
        removeProductWishlistState.add(RemoveProductWishlistState.error(
          event.error,
          removeProductWishlistResponse: event.data,
        ));
      } else {
        removeProductWishlistState.add(event);
      }
    });
  }

  @override
  void dispose() {
    removeProductWishlistState.close();
    super.dispose();
  }
}
