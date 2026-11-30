import 'package:rxdart/rxdart.dart';

import '../../../Base/base_bloc.dart';
import '../../Checkout/ds/get_payment_method_ds.dart';
import '../ds/selected_product_ds.dart';
import '../state/selected_product_state.dart';


class GetProductBloc extends BaseBloc{
  final _getProductDs=GetProductDs();
  final getProductState=PublishSubject<GetProductState>();

  void getProductDs(String slug){
    final result=_getProductDs.getProductDs(slug).map((data) =>
        GetProductState.completed(data)).onErrorReturnWith((error, stackTrace){
      return GetProductState.error(error);
    }).startWith(GetProductState.loading());
    result.listen((event) {
      if(event.isError()){
        getProductState.add(GetProductState.error(event.error,methodList: event.data));
      }
      else{
        getProductState.add(event);
      }
    });
  }
  @override
  void dispose() {
    getProductState.close();
    super.dispose();
  }
}