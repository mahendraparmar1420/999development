import 'package:rxdart/rxdart.dart';
import 'package:treak_and_trail/Screen/wishlist/get_Wishlist_Api/wishlist_ds.dart';
import 'package:treak_and_trail/Screen/wishlist/get_Wishlist_Api/wishlist_state.dart';

import '../../../../../base/base_bloc.dart';

class WishlistBloc extends BaseBloc {
  final _wishlistDS = WishlistDs();

  final wishlistState = PublishSubject<WishlistState>();

  void wishlistDS() {
    final result = _wishlistDS.wishlistDS()
        .map((data) => WishlistState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return WishlistState.error(error);
    }).startWith(WishlistState.loading());
    result.listen((event) {
      if (event.isError()) {
        wishlistState.add(WishlistState.error(
          event.error,
          wishlistResponse: event.data,
        ));
      } else {
        wishlistState.add(event);
      }
    });
  }

  @override
  void dispose() {
    wishlistState.close();
    super.dispose();
  }
}
