import 'package:rxdart/rxdart.dart';
import 'package:treak_and_trail/Base/base_bloc.dart';

import '../ds/Get_customer_ds.dart';
import '../state/Get_customer_state.dart';

class GetCustomerBloc extends BaseBloc{
  final _getCustomerDs=GetCustomerDs();
  final customerState=PublishSubject<GetCustomerState>();

  void customerDs({required String token}){
    final result=_getCustomerDs
        .customerDs(token: token).map((data) => GetCustomerState.completed(data))
        .onErrorReturnWith((error, stackTrace){
      return GetCustomerState.error(error);
    }).startWith(GetCustomerState.loading());
    result.listen((event) {
      if(event.isError()){
        return customerState.add(GetCustomerState.error(event.error,getCustomerResponse: event.data));
      }
      else{
        return customerState.add(event);
      }
    });
  }

  @override
  void dispose() {
   customerState.close();
    super.dispose();
  }
}