import 'package:rxdart/rxdart.dart';
import 'package:treak_and_trail/API/Checkout/ds/get_payment_method_ds.dart';
import 'package:treak_and_trail/API/Checkout/state/get_payment_method_state.dart';
import 'package:treak_and_trail/Base/base_bloc.dart';

class GetPaymentMethodBloc extends BaseBloc{
  final _paymentDs=GetPaymentMethodDs();
  final paymentState=PublishSubject<GetPaymentMethodState>();

  void paymentDs(){
    final result=_paymentDs.paymentDs().map((data) =>
        GetPaymentMethodState.completed(data)).onErrorReturnWith((error, stackTrace){
          return GetPaymentMethodState.error(error);
    }).startWith(GetPaymentMethodState.loading());
    result.listen((event) {
      if(event.isError()){
        paymentState.add(GetPaymentMethodState.error(event.error,methodList: event.data));
      }
      else{
        paymentState.add(event);
      }
    });
  }
  @override
  void dispose() {
    paymentState.close();
    super.dispose();
  }
}