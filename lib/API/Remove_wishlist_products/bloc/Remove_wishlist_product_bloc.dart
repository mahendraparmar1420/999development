import 'package:rxdart/rxdart.dart';
import 'package:treak_and_trail/API/Remove_wishlist_products/ds/Remove_wishlist_product_ds.dart';
import 'package:treak_and_trail/API/Remove_wishlist_products/state/Remove_wishlist_product_state.dart';
import 'package:treak_and_trail/Base/base_bloc.dart';

class RemoveWishlistProductBloc extends BaseBloc{
  final _removeWishlistProductDS=RemoveWishlistProductDS();
  final removeWishlistProductState=PublishSubject<RemoveWishlistProductState>();

  void removeDs({required String uid,required String pid}){
    final result=_removeWishlistProductDS
        .removeDs(uid: uid, pid: pid).map((data) => RemoveWishlistProductState.completed(data))
        .onErrorReturnWith((error, stackTrace){
         return RemoveWishlistProductState.error(error);
    }).startWith(RemoveWishlistProductState.loading());
    result.listen((event) {
      if(event.isError()){
        removeWishlistProductState.add(RemoveWishlistProductState.error(event.error,removeWishlistProductResponse: event.data));
      }
      else{
        removeWishlistProductState.add(event);
      }
    });
  }
  @override
  void dispose(){
   removeWishlistProductState.close();
   super.dispose();
  }
}