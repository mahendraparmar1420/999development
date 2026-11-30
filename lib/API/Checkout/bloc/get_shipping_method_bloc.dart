import 'package:rxdart/rxdart.dart';
import 'package:treak_and_trail/API/Checkout/ds/get_shipping_method_ds.dart';
import 'package:treak_and_trail/API/Checkout/entity/get_shipping_method_request.dart';
import 'package:treak_and_trail/API/Checkout/state/get_shipping_method_state.dart';
import 'package:treak_and_trail/Base/base_bloc.dart';

class GetShippingMethodBloc extends BaseBloc{
  final _shippingDs=GetShippingMethodDs();
  final shippingState=PublishSubject<GetShippingMethodState>();

  void shippingDs({required GetShippingMethodRequest getShippingMethodRequest}){
    final result=_shippingDs
        .shippingDs(getShippingMethodRequest: getShippingMethodRequest)
        .map((data) => GetShippingMethodState.completed(data))
    .onErrorReturnWith((error, stackTrace){
     return GetShippingMethodState.error(error);
    }).startWith(GetShippingMethodState.loading());
    result.listen((event) {
      if(event.isError()){
        shippingState.add(GetShippingMethodState.error(event.error,getShippingMethodResponse: event.data));
      }
      else{
        shippingState.add(event);
      }
    });
  }

  @override
  void dispose(){
    shippingState.close();
    super.dispose();
  }
}