import 'package:rxdart/rxdart.dart';
import 'package:treak_and_trail/API/Remove_wishlist_products/ds/Return_wishlist_information_ds.dart';
import 'package:treak_and_trail/API/Remove_wishlist_products/state/Return_wishlist_information_state.dart';
import 'package:treak_and_trail/Base/base_bloc.dart';

class ReturnWishlistInformationBloc extends BaseBloc{
  final _returnWishlistInformationDs=ReturnWishlistInformationDS();
  final returnState=PublishSubject<ReturnWishlistInformationState>();

  void wishlistDs({required String uid}){
    final result=_returnWishlistInformationDs
        .wishlistDs(uid: uid).map((data) => ReturnWishlistInformationState.completed(data))
        .onErrorReturnWith((error, stackTrace){
          return ReturnWishlistInformationState.error(error);
    }).startWith(ReturnWishlistInformationState.loading());
    result.listen((event) {
      if(event.isError()){
        returnState.add(ReturnWishlistInformationState.error(event.error,returnWishlistInformationResponse: event.data));
      }
      else{
        returnState.add(event);
      }
    });
  }
  @override
  void dispose(){
    returnState.close();
    super.dispose();
  }
}